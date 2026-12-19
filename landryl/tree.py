"""Skill trees shown in Minecraft dialogs (docs/spells): model, drawn shape, dialog contents.

In game three kinds of node act: the moveset changes of landryl/moves.py IMPLEMENTED
(weapons:move/*), the abilities of landryl/abilities.py ABILITIES (weapons:ability/*) and the
passives that are a plain bonus to a sub effect the pack reads (`Node.gives`,
weapons:tree/<category>/bonuses). The hover text of every other node says that it does nothing
yet (`in_game`): no ultimates, no mana, no sub effects of the trees.

- A tree belongs to a weapon category and has three styles. A style has one ultimate, three
  abilities and any number of moveset changes, sub effects, passives and keystones. `shared`
  nodes belong to no style.
- `shape` draws the tree: one string per row, two characters per cell. A cell is empty (two
  spaces), a node (its two-character id) or a piece of line: a box-drawing character, followed
  by ─ when the line goes on to the right, by a space when it does not. Two nodes joined by a
  line, or side by side, are linked.
- A node can be bought when enough of the nodes linked to it are unlocked: `needs`, 1 unless
  given. Ultimates need nothing: they are the first nodes of a style. A node with `levels` is
  bought one level at a time and counts as unlocked from the first. A player owns any number
  of ultimates and uses one: the last one bought, or the one clicked.
- The grid is the text of a dialog body, in the font weapons:tree (landryl/glyphs.py): each row is
  one text line of 18 px cells followed by an empty line (text lines are 9 px apart). The
  whole tree is on one screen (MAX_ROWS).
- A node's tile carries the hover text and, when a click does something, the click. Clicks
  run /trigger weapons.tree set <value>: the only command a player may run from a dialog
  without the confirmation screen. weapons:tree/trigger reads the value (*_value below).
- The dialogs are sent inline (/dialog show @s {...}), built per player by
  weapons:tree/<category>/open, so they follow /reload. Only the list of trees also exists in
  the dialog registry (LAUNCHER), which the game reads when the world is opened: the pause
  menu can only open registry dialogs.
- Per player: weapons.mastery.<category> (level; POINTS_PER_LEVEL skill points each, for that
  tree alone), weapons.node.<category>.<key> (levels bought) and weapons.ultimate.<category>
  (number of the style whose ultimate is in use, 0 for none).
"""

import copy
import itertools
import re
from collections import deque
from typing import Any, Literal, NamedTuple

from beet import ErrorMessage
from PIL import Image
from pydantic import BaseModel, ConfigDict, Field, PrivateAttr, ValidationError, model_validator

from .abilities import ABILITIES, ULTIMATES, cost_lines
from .font import FontMetrics, MissingGlyph
from .glyphs import F_TREE, TREE_BLANK, TREE_KINDS, TREE_LINES, TREE_MARGIN, TREE_MARGIN_WIDTH, TREE_MAX_LEVELS, TREE_TILE, tree_connector, tree_end, tree_node
from .icons import F_ICONS, tree_icon
from .identifications import ELEMENTS, IDENTIFICATIONS, WAITING
from .moves import IMPLEMENTED
from .nodes import made_nodes
from .preview import draw_text, grid
from .weapon import CATEGORIES, Category

__all__ = [
    "SkillTree", "Style", "Node", "Entry", "TreeDialog", "Change", "create_tree", "build_dialog", "check_layout", "launcher",
    "shown", "free_points", "node_state", "click", "node_view", "node_changes", "open_value", "reset_value", "click_value",
    "mastery_objective", "node_objective", "ultimate_objective", "cell_path", "preview", "preview_states", "overview", "in_game", "TRIGGER",
    "LAUNCHER", "LIST_VALUE", "DIALOG_PATH", "POINTS_PATH", "STATUS_PATH", "MASTERY_MAX_LEVEL", "POINTS_PER_LEVEL",
    "LOCKED", "AVAILABLE", "COSTLY", "MAXED", "MAX_ROWS", "MAX_COLUMNS", "PADDING", "C_DIM", "icon_colour", "dim", "line_widths",
]

# Rows that fit on screen at GUI scale 2 in a maximised window on a 1080p monitor (503 px of
# GUI height, less 33 of header and 33 of footer: 23 rows fit, one is kept spare). A taller
# dialog scrolls, and goes back to the top each time it is sent again, that is after every
# click on a node.
MAX_ROWS = 22
MAX_COLUMNS = 27
MAX_NODES = 100  # two digits of the trigger value
MASTERY_MAX_LEVEL = 100
POINTS_PER_LEVEL = 1
TRIGGER = "weapons.tree"
LAUNCHER = "weapons:skill_trees"
LIST_VALUE = 1  # trigger value that opens the list of trees (what a plain /trigger weapons.tree sets)

PADDING = 4  # around the text of a dialog body (FocusableTextWidget), on each side
LIST_WIDTH = 248
BUTTON_WIDTH = 100

# what a click on a node can do, as weapons:tree/<category>/node/<key>/state leaves it in
# #state: nothing (not enough linked nodes), buy its next level, nothing (not enough skill
# points), nothing (every level bought)
LOCKED, AVAILABLE, COSTLY, MAXED = 0, 1, 2, 3
KINDS = {
    "ultimate": "Ultimate", "ability": "Ability", "moveset": "Moveset change",
    "effect": "Sub effect", "passive": "Passive", "keystone": "Keystone",
}
C_DIM = "#787878"  # locked nodes, lines not taken
C_COSTLY = "#BEBEBE"  # node within reach, not enough skill points
C_AVAILABLE = "#FFFFFF"
C_SHARED = "#F4E3B0"  # unlocked node of no style
C_LIT = "#F4F4F4"  # line between two unlocked nodes of different styles

# where the commands write into the dialog (storage weapons:tmp)
DIALOG_PATH = "tree.dialog"
POINTS_PATH = f"{DIALOG_PATH}.title.extra[2].text"  # the skill points left, in the title
STATUS_PATH = "hover_event.value.extra[-1]"  # in a node's tile: the last lines of its hover text

Cell = tuple[int, int]  # column, row
Ends = tuple[int, int, int, int]  # north, east, south, west

# characters of a piece of line in a shape: whether it goes north, east, south, west
BOX: dict[str, tuple[bool, bool, bool, bool]] = {
    "│": (True, False, True, False), "─": (False, True, False, True),
    "┌": (False, True, True, False), "┐": (False, False, True, True),
    "└": (True, True, False, False), "┘": (True, False, False, True),
    "├": (True, True, True, False), "┤": (True, False, True, True),
    "┬": (False, True, True, True), "┴": (True, True, False, True), "┼": (True, True, True, True),
}
STEPS = ((0, -1), (1, 0), (0, 1), (-1, 0))
SIDES = ("top", "right", "bottom", "left")


def cell_path(index: int) -> str:
    """Component number `index` of the tree text."""
    return f"{DIALOG_PATH}.body[0].contents.extra[{index}]"


def mastery_objective(category: str) -> str:
    return f"weapons.mastery.{category}"


def node_objective(category: str, key: str) -> str:
    return f"weapons.node.{category}.{key}"


def ultimate_objective(category: str) -> str:
    return f"weapons.ultimate.{category}"


def _mix(colour: str, other: tuple[int, int, int], share: float) -> str:
    """`colour` with that share of `other`."""
    channels = (int(colour[index : index + 2], 16) for index in (1, 3, 5))
    return "#" + "".join(f"{round(channel + (target - channel) * share):02X}" for channel, target in zip(channels, other))


def dim(colour: str) -> str:
    """The colour of a node not wholly bought (or an ultimate not in use)."""
    return _mix(colour, (40, 40, 40), 0.45)


def icon_colour(tile_look: str, tile_colour: str) -> str:
    """The colour of the icon over a tile: light on the dark socket of a node not unlocked,
    dark on the colour of an unlocked one. Never a colour the HUD shader moves (landryl/hud.py:
    red = green = blue + 1)."""
    if tile_look == "hollow":
        colour = "#6E6E6E" if tile_colour == C_DIM else "#A8A8A8"
    elif tile_look == "ready":
        colour = "#FFFFFF"
    else:
        colour = _mix(tile_colour, (24, 24, 24), 0.75)
    red, green, blue = (int(colour[index : index + 2], 16) for index in (1, 3, 5))
    if red == green and blue == red - 1:
        colour = f"#{red:02X}{green:02X}{red:02X}"
    return colour


# ------------------------------------------------------------------ Model


# A passive written "+2% Critical Rate per level." is a bonus to that sub effect, named by the
# label and the unit of landryl/identifications.py. A plain number also names a sub effect counted
# over time ("+10 Life Steal": Life Steal /3s) or the raw one of a pair ("+10 Health Regen":
# Health Regen Raw). "Defence against every element" is every element's Defence.
BONUS_TEXT = re.compile(r"([+-]\d+)(%?) (.+) per level\.")
EVERY_DEFENCE = "defence against every element"
_STATS = {(stat.label.lower(), stat.unit): stat.key for stat in IDENTIFICATIONS}


def _bonus(text: str) -> dict[str, int]:
    found = BONUS_TEXT.fullmatch(text)
    if not found:
        return {}
    amount, unit, label = int(found[1]), found[2], found[3].lower()
    if (label, unit) == (EVERY_DEFENCE, "%"):
        return {f"{element}Defence": amount for element in ELEMENTS}
    names = [(label, unit)]
    if not unit:
        names += [(label, "/3s"), (label, "/5s"), (f"{label} raw", "")]
    for name in names:
        if name in _STATS:
            return {_STATS[name]: amount}
    return {}


class Node(BaseModel):
    model_config = ConfigDict(extra="forbid")

    name: str
    kind: Literal["ultimate", "ability", "moveset", "effect", "passive", "keystone"]
    cost: int = Field(ge=1)  # skill points, for each level
    levels: int = Field(1, ge=1, le=TREE_MAX_LEVELS)
    needs: int = Field(1, ge=1)  # linked nodes that must be unlocked before this one
    tags: str = ""  # what kind of ability ("Strike, Melee")
    text: str
    key: str | None = Field(None, pattern=r"^[a-z][a-z0-9_]*$")  # scoreboard weapons.node.<category>.<key>; from the name if not given

    @model_validator(mode="after")
    def _consistent(self) -> "Node":
        if self.levels > 1 and self.kind != "passive":
            raise ValueError("only passives have levels: only their tile can show a level")
        if self.needs > 1 and self.kind == "ultimate":
            raise ValueError("an ultimate needs no other node: it is the first node of its style")
        if self.key is None:
            self.key = re.sub(r"[^a-z0-9]+", "_", self.name.lower()).strip("_")
            if not re.fullmatch(r"[a-z][a-z0-9_]*", self.key):
                raise ValueError(f"no scoreboard key can be made from the name {self.name!r}: give key=")
        return self

    @property
    def gives(self) -> dict[str, int]:
        """What each level of a passive adds to the player's sub effects (key → amount), read
        from its text. Empty when the text is anything else than such a bonus."""
        return _bonus(self.text) if self.kind == "passive" else {}


class Style(BaseModel):
    model_config = ConfigDict(extra="forbid")

    name: str
    colour: str = Field(pattern=r"^#[0-9A-F]{6}$")  # of its unlocked nodes
    text: str  # one line about the style, shown on its ultimate
    nodes: dict[str, Node]  # id in the shape: node

    @model_validator(mode="after")
    def _consistent(self) -> "Style":
        for kind, count in (("ultimate", 1), ("ability", 3)):
            found = sum(1 for node in self.nodes.values() if node.kind == kind)
            if found != count:
                raise ValueError(f"the style {self.name} has {found} nodes of kind {kind}, a style has {count}")
        return self

    @property
    def cost(self) -> int:
        """Skill points of every level of every node."""
        return sum(node.cost * node.levels for node in self.nodes.values())


class Entry(NamedTuple):
    """A node in its tree."""

    index: int  # the last two digits of its trigger value
    id: str  # in the shape
    node: Node
    style: int | None  # index of its style; None: shared
    cell: Cell

    @property
    def key(self) -> str:
        return self.node.key


class Line(NamedTuple):
    ends: Ends  # tree_end towards north, east, south, west
    pairs: tuple[tuple[str, str], ...]  # keys of the pairs of nodes this piece joins
    colour: str  # when one of those pairs is unlocked


class Layout(NamedTuple):
    columns: int
    rows: int
    entries: tuple[Entry, ...]
    requires: dict[str, tuple[str, ...]]  # key: keys of the linked nodes a player can unlock before it
    lines: dict[Cell, Line]


class SkillTree(BaseModel):
    model_config = ConfigDict(extra="forbid")

    category: Category
    lines: Literal[TREE_LINES] = "plain"  # how the lines are drawn  # type: ignore[valid-type]
    shape: list[str] = Field(min_length=1, max_length=MAX_ROWS)
    styles: list[Style] = Field(min_length=3, max_length=3)
    shared: dict[str, Node] = {}
    _layout: Layout = PrivateAttr()

    @model_validator(mode="after")
    def _consistent(self) -> "SkillTree":
        for id, node in self.shared.items():
            if node.kind in ("ultimate", "ability"):
                raise ValueError(f"{id}: an {node.kind} belongs to a style")
        self._layout = _read_shape(self)
        return self

    @property
    def number(self) -> int:
        """1 Acies … 6 Focus: the tree's digit in the trigger values."""
        return list(CATEGORIES).index(self.category) + 1

    @property
    def name(self) -> str:
        return self.category.capitalize()

    @property
    def layout(self) -> Layout:
        return self._layout

    @property
    def entries(self) -> tuple[Entry, ...]:
        return self._layout.entries

    def entry(self, key: str) -> Entry:
        return next(entry for entry in self.entries if entry.key == key)

    def requires(self, entry: Entry) -> tuple[str, ...]:
        """Keys of the nodes linked to it that a player can unlock before it: the others open
        only through it."""
        return self._layout.requires[entry.key]

    def colour(self, entry: Entry) -> str:
        return C_SHARED if entry.style is None else self.styles[entry.style].colour


def _read_shape(tree: SkillTree) -> Layout:
    """Places the nodes and the lines drawn in tree.shape, and finds which nodes each line joins."""
    found: dict[str, tuple[Node, int | None]] = {}
    for number, group in [*enumerate(style.nodes for style in tree.styles), (None, tree.shared)]:
        for id, node in group.items():
            if not re.fullmatch(r"[A-Za-z0-9]{2}", id):
                raise ValueError(f"{id!r}: the id of a node is two letters or digits, as drawn in the shape")
            if id in found:
                raise ValueError(f"two nodes with the id {id}")
            found[id] = (node, number)
    if len(found) > MAX_NODES:
        raise ValueError(f"{len(found)} nodes, at most {MAX_NODES}")
    keys = [node.key for node, _ in found.values()]
    for key in sorted({key for key in keys if keys.count(key) > 1}):
        raise ValueError(f"two nodes with the scoreboard key {key!r}: give one of them another name or key=")

    width = max(len(row) for row in tree.shape)
    if width % 2 or not 2 <= width <= 2 * MAX_COLUMNS:
        raise ValueError(f"the longest row of the shape has {width} characters: two for each cell, at most {MAX_COLUMNS} cells")
    columns, rows = width // 2, len(tree.shape)
    cell_of: dict[str, Cell] = {}
    node_at: dict[Cell, str] = {}
    drawn: dict[Cell, tuple[bool, bool, bool, bool]] = {}
    for row, text in enumerate(tree.shape):
        text = text.ljust(width)
        for column in range(columns):
            pair, cell = text[2 * column : 2 * column + 2], (column, row)
            if pair == "  ":
                continue
            if pair[0] in BOX:
                if pair[1] != ("─" if BOX[pair[0]][1] else " "):
                    raise ValueError(f"row {row}, cell {column}: {pair[0]} is followed by {pair[1]!r}; expected {'─' if BOX[pair[0]][1] else 'a space'} (are the cells of this row two characters each?)")
                drawn[cell] = BOX[pair[0]]
            elif pair not in found:
                raise ValueError(f"row {row}, cell {column}: {pair!r} is neither a piece of line nor the id of a node (are the cells of this row two characters each?)")
            elif pair in cell_of:
                raise ValueError(f"the node {pair} is drawn twice")
            else:
                cell_of[pair] = cell
                node_at[cell] = pair
    for id in found:
        if id not in cell_of:
            raise ValueError(f"the node {id} ({found[id][0].name}) is not drawn in the shape")
    entries = tuple(Entry(index, id, node, style, cell_of[id]) for index, (id, (node, style)) in enumerate(found.items()))
    entry_at = {entry.cell: entry for entry in entries}

    def large(entry: Entry) -> int:
        return TREE_KINDS[entry.node.kind] - TREE_TILE

    for entry in entries:
        column, row = entry.cell
        if large(entry):
            # it hangs over the cells around: above the first row and below the last one the
            # dialog would cut it
            if entry.node.kind == "ultimate" and row in (0, rows - 1):
                raise ValueError(f"{entry.id}: an ultimate is larger than its cell, it cannot be in the first or in the last row")
            for dx, dy in itertools.product((-1, 0, 1), repeat=2):
                other = entry_at.get((column + dx, row + dy))
                if other is not None and other is not entry:
                    raise ValueError(f"{entry.id} and {other.id} touch: an {entry.node.kind} is larger than its cell, leave a cell around it")

    # ends of every piece of line
    ends: dict[Cell, Ends] = {}
    for (column, row), open_sides in drawn.items():
        found_ends = []
        for side, (dx, dy) in enumerate(STEPS):
            towards = (column + dx, row + dy)
            if not open_sides[side]:
                found_ends.append(0)
            elif towards in entry_at:
                found_ends.append(tree_end(entry_at[towards].node.kind))
            elif towards in drawn and drawn[towards][(side + 2) % 4]:
                found_ends.append(tree_end())
            else:
                raise ValueError(f"row {row}, cell {column}: the line leads nowhere on its {SIDES[side]} side")
        ends[column, row] = tuple(found_ends)  # type: ignore[assignment]

    # nodes joined by each connected group of pieces, and the shortest way between each two
    pairs: dict[Cell, list[tuple[str, str]]] = {cell: [] for cell in drawn}
    styles: dict[Cell, set[int | None]] = {}
    links: set[tuple[str, str]] = set()
    seen: set[Cell] = set()
    for start in drawn:
        if start in seen:
            continue
        group = {start}
        queue = deque([start])
        while queue:
            column, row = queue.popleft()
            for side, (dx, dy) in enumerate(STEPS):
                towards = (column + dx, row + dy)
                if drawn[column, row][side] and towards in drawn and towards not in group:
                    group.add(towards)
                    queue.append(towards)
        seen |= group
        doors: dict[str, set[Cell]] = {}  # key of a node: pieces of the group next to it
        for column, row in sorted(group):
            for side, (dx, dy) in enumerate(STEPS):
                entry = entry_at.get((column + dx, row + dy))
                if drawn[column, row][side] and entry is not None:
                    doors.setdefault(entry.key, set()).add((column, row))
        if len(doors) < 2:
            raise ValueError(f"row {start[1]}, cell {start[0]}: this line joins fewer than two nodes")
        for cell in group:
            styles[cell] = {tree_entry.style for tree_entry in entries if tree_entry.key in doors}
        for first, second in itertools.combinations(sorted(doors, key=keys.index), 2):
            links.add((first, second))
            for cell in _way(drawn, group, doors[first], doors[second]):
                pairs[cell].append((first, second))
    for entry in entries:
        for side in (1, 2):  # nodes side by side
            other = entry_at.get((entry.cell[0] + STEPS[side][0], entry.cell[1] + STEPS[side][1]))
            if other is not None:
                links.add(tuple(sorted((entry.key, other.key), key=keys.index)))  # type: ignore[arg-type]

    near = {key: tuple(other for other in keys if (key, other) in links or (other, key) in links) for key in keys}
    starts = [entry.key for entry in entries if entry.node.kind == "ultimate"]

    def reached_without(skipped: str | None) -> set[str]:
        """Keys reached from the ultimates along the links, never going through `skipped`."""
        reached = {key for key in starts if key != skipped}
        queue = deque(sorted(reached))
        while queue:
            for key in near[queue.popleft()]:
                if key != skipped and key not in reached:
                    reached.add(key)
                    queue.append(key)
        return reached

    everything = reached_without(None)
    requires = {}
    for entry in entries:
        if entry.key not in everything:
            raise ValueError(f"{entry.id} ({entry.node.name}) can never be bought: no line leads to it from an ultimate")
        before = reached_without(entry.key)
        requires[entry.key] = tuple(key for key in near[entry.key] if key in before)
        if entry.node.kind != "ultimate" and entry.node.needs > len(requires[entry.key]):
            raise ValueError(f"{entry.id} needs {entry.node.needs} linked nodes, and only {len(requires[entry.key])} of those linked to it can be unlocked before it")

    lines = {}
    for cell in drawn:
        style = next(iter(styles[cell]))
        colour = C_LIT if len(styles[cell]) > 1 or style is None else _mix(tree.styles[style].colour, (255, 255, 255), 0.5)
        lines[cell] = Line(ends[cell], tuple(pairs[cell]), colour)
    return Layout(columns, rows, entries, requires, lines)


def _way(drawn: dict[Cell, tuple[bool, bool, bool, bool]], group: set[Cell], starts: set[Cell], goals: set[Cell]) -> list[Cell]:
    """Pieces of a group of lines on the shortest way from one of `starts` to one of `goals`."""
    before: dict[Cell, Cell | None] = {cell: None for cell in starts}
    queue = deque(sorted(starts))
    while queue:
        cell = queue.popleft()
        if cell in goals:
            way = [cell]
            while before[way[-1]] is not None:
                way.append(before[way[-1]])  # type: ignore[arg-type]
            return way
        for side, (dx, dy) in enumerate(STEPS):
            towards = (cell[0] + dx, cell[1] + dy)
            if drawn[cell][side] and towards in group and towards not in before:
                before[towards] = cell
                queue.append(towards)
    raise AssertionError("the pieces of a group are connected")


def create_tree(data: dict[str, Any]) -> SkillTree:
    try:
        return SkillTree.model_validate(data)
    except ValidationError as exc:
        details = "\n".join(f"  - {'.'.join(map(str, e['loc'])) or '(tree)'}: {e['msg']}" for e in exc.errors())
        raise ErrorMessage(f"Error in the skill tree {data.get('category', '?')!r}:\n{details}") from None


# ------------------------------------------------------------------ Trigger values (weapons:tree/trigger)


def open_value(tree: SkillTree) -> int:
    """Also in the list of trees kept by the dialog registry, which changes only when the world
    is opened again: changing these values breaks the pause menu button until then."""
    return 1000 + 10 * tree.number


def reset_value(tree: SkillTree) -> int:
    return 2000 + tree.number


def click_value(tree: SkillTree, entry: Entry) -> int:
    return 10000 + 100 * tree.number + entry.index


def _command(value: int) -> str:
    return f"trigger {TRIGGER} set {value}"


def _button(label: str, value: int, tooltip: str | None = None) -> dict[str, Any]:
    button: dict[str, Any] = {"label": label, "width": BUTTON_WIDTH, "action": {"type": "minecraft:run_command", "command": _command(value)}}
    if tooltip:
        button["tooltip"] = tooltip
    return button


# ------------------------------------------------------------------ State (mirror of the commands)


def free_points(tree: SkillTree, mastery: int, levels: dict[str, int]) -> int:
    """weapons:tree/<category>/points: skill points of the mastery level not spent in this tree.
    `levels`: key of a node: levels bought."""
    return mastery * POINTS_PER_LEVEL - sum(entry.node.cost * levels.get(entry.key, 0) for entry in tree.entries)


def node_state(tree: SkillTree, entry: Entry, levels: dict[str, int], points: int) -> int:
    """weapons:tree/<category>/node/<key>/state."""
    level = levels.get(entry.key, 0)
    if level >= entry.node.levels:
        return MAXED
    unlocked = sum(1 for key in tree.requires(entry) if levels.get(key, 0) >= 1)
    if entry.node.kind != "ultimate" and level == 0 and unlocked < entry.node.needs:
        return LOCKED
    return AVAILABLE if points >= entry.node.cost else COSTLY


def click(tree: SkillTree, entry: Entry, mastery: int, levels: dict[str, int], ultimate: int) -> tuple[dict[str, int], int]:
    """weapons:tree/<category>/node/<key>/click: the levels bought and the ultimate in use after
    a click on that node."""
    state = node_state(tree, entry, levels, free_points(tree, mastery, levels))
    if state == AVAILABLE:
        levels = {**levels, entry.key: levels.get(entry.key, 0) + 1}
    if entry.node.kind == "ultimate" and state != COSTLY:
        ultimate = entry.style + 1  # type: ignore[operator]
    return levels, ultimate


# ------------------------------------------------------------------ Tiles of the nodes


def _points(count: int) -> str:
    return f"{count} skill point" + ("" if count == 1 else "s")


def _requirement(tree: SkillTree, entry: Entry) -> str:
    names = [tree.entry(key).node.name for key in tree.requires(entry)]
    if len(names) == 1:
        return f"Requires {names[0]}"
    if entry.node.needs == 1:
        return "Requires " + " or ".join(names)
    if entry.node.needs == len(names):
        return "Requires " + " and ".join(names)
    return f"Requires {entry.node.needs} of: " + ", ".join(names)


def _status(tree: SkillTree, entry: Entry, level: int, state: int, in_use: bool) -> dict[str, Any]:
    """Last lines of the hover text: what the player has of the node and what a click does."""
    node = entry.node
    rows: list[tuple[str, str]] = []
    if node.levels > 1:
        rows.append((f"Level {level}/{node.levels}", "green" if level else "gray"))
    if state == LOCKED:
        rows.append((_requirement(tree, entry), "red"))
        rows.append((f"Costs {_points(node.cost)}" + (" a level" if node.levels > 1 else ""), "gray"))
    elif state == AVAILABLE:
        rows.append(((f"Click for level {level + 1}" if node.levels > 1 else "Click to unlock") + f": {_points(node.cost)}", "yellow"))
    elif state == COSTLY:
        rows.append(((f"Level {level + 1} costs" if node.levels > 1 else "Costs") + f" {_points(node.cost)}", "red"))
    elif node.kind == "ultimate":
        rows.extend([("Ultimate in use", "gold")] if in_use else [("Unlocked", "green"), ("Click to use it as your ultimate", "yellow")])
    elif node.levels == 1:
        rows.append(("Unlocked", "green"))
    return {"text": "\n", "extra": [{"text": f"\n{text}", "color": colour} for text, colour in rows]}


def in_game(tree: SkillTree, entry: Entry) -> bool:
    """Whether buying the node changes something in game today: a moveset change the moves read
    (landryl/moves.py), an ability or an ultimate that is made (landryl/abilities.py), a sub effect,
    a keystone or a passive that is made (landryl/nodes.py), or a passive that adds to sub effects
    the pack reads."""
    if entry.key in IMPLEMENTED.get(tree.category, ()) or entry.key in made_nodes(tree.category):
        return True
    if entry.node.kind == "ability" and entry.key in ABILITIES.get(tree.category, ()):
        return True
    if entry.node.kind == "ultimate" and entry.key in ULTIMATES.get(tree.category, ()):
        return True
    gives = entry.node.gives
    return bool(gives) and not set(gives) & WAITING


def node_view(tree: SkillTree, entry: Entry, level: int, state: int, in_use: bool = False) -> dict[str, Any]:
    """Tile of a node of which the player bought `level` levels: look, colour, hover text and,
    when a click does something, the click. `in_use`: it is the ultimate the player uses."""
    node = entry.node
    colour = tree.colour(entry)
    dimmed = dim(colour)
    if level == 0:
        look, tile_colour = ("ready", C_AVAILABLE) if state == AVAILABLE else ("hollow", C_DIM if state == LOCKED else C_COSTLY)
    elif node.kind == "ultimate":
        look, tile_colour = ("active", colour) if in_use else ("filled", dimmed)
    elif node.levels > 1:
        look, tile_colour = f"level{level}", colour if state == MAXED else dimmed
    else:
        look, tile_colour = "filled", colour
    about = [{"text": node.name, "color": colour, "bold": True}]
    style = None if entry.style is None else tree.styles[entry.style]
    about.append({"text": "\n" + (f"{style.name} - " if style else "") + KINDS[node.kind], "color": "gray"})
    if node.tags:
        about.append({"text": f"\n{node.tags}", "color": "dark_aqua"})
    about.append({"text": f"\n{node.text}", "color": "white"})
    if node.kind == "ability" and entry.key in ABILITIES.get(tree.category, ()):
        about.extend(cost_lines(tree.category, entry.key, node.cost))
    if not in_game(tree, entry):
        about.append({"text": "\nNot in the game yet: buying it changes nothing.", "color": "dark_gray", "italic": True})
    if node.kind == "ultimate":
        about.append({"text": f"\n\n{style.name}: {style.text}", "color": "gray"})
        about.append({"text": f"\nThe whole style costs {_points(style.cost)}.", "color": "dark_gray"})
    about.append(_status(tree, entry, level, state, in_use))
    component: dict[str, Any] = {
        "text": tree_node(node.kind, look),
        "color": tile_colour,
        "hover_event": {"action": "show_text", "value": {"text": "", "extra": about}},
    }
    # the icon of an ability or an ultimate over its tile (landryl/icons.py; the HUD shows the same)
    if (node.kind == "ability" and entry.key in ABILITIES.get(tree.category, ())) or (node.kind == "ultimate" and entry.key in ULTIMATES.get(tree.category, ())):
        component["extra"] = [{"text": tree_icon(tree.category, entry.key, node.kind), "font": F_ICONS, "color": icon_colour(look, tile_colour)}]
    if state == AVAILABLE or (node.kind == "ultimate" and state == MAXED and not in_use):
        component["click_event"] = {"action": "run_command", "command": _command(click_value(tree, entry))}
    return component


def _base_view(tree: SkillTree, entry: Entry) -> dict[str, Any]:
    """The tile in the dialog before the commands change it: one without a click."""
    return node_view(tree, entry, 0, COSTLY if entry.node.kind == "ultimate" else LOCKED)


class Change(NamedTuple):
    """What weapons:tree/<category>/open changes in the tile of a node, and when."""

    level: int  # #level
    state: int  # #state
    in_use: bool | None  # an unlocked ultimate: whether the player uses it. None: it does not matter
    merge: dict[str, Any]  # keys of the tile that get a new value
    status: dict[str, Any] | None  # new last lines of the hover text (STATUS_PATH)


def node_changes(tree: SkillTree, entry: Entry) -> list[Change]:
    """Every situation of a node other than the one of its tile in the dialog as built."""
    node = entry.node
    situations: list[tuple[int, int, bool | None]] = [(0, AVAILABLE, None)]
    if node.kind == "ultimate":
        situations += [(1, MAXED, False), (1, MAXED, True)]
    else:
        situations.append((0, COSTLY, None))
        for level in range(1, node.levels):
            situations += [(level, AVAILABLE, None), (level, COSTLY, None)]
        situations.append((node.levels, MAXED, None))
    base = _base_view(tree, entry)
    changes = []
    for level, state, in_use in situations:
        view = node_view(tree, entry, level, state, bool(in_use))
        status = view["hover_event"]["value"]["extra"][-1]
        changes.append(Change(
            level, state, in_use,
            {key: view[key] for key in ("text", "color", "click_event", "extra") if view.get(key) != base.get(key)},
            None if status == base["hover_event"]["value"]["extra"][-1] else status,
        ))
    return changes


# ------------------------------------------------------------------ Dialogs


def launcher(trees: list[SkillTree]) -> dict[str, Any]:
    """The list of trees. No button closes it: with after_action none only Esc does."""
    return {
        "type": "minecraft:multi_action",
        "title": "Skill Trees",
        "pause": False,
        "after_action": "none",
        "body": {"type": "minecraft:plain_message", "width": LIST_WIDTH, "contents": {"text": "", "color": "gray", "extra": [
            {"text": "Every weapon category has its own mastery level and skill tree."},
            {"text": "\nEsc closes.", "color": "dark_gray"},
        ]}},
        "actions": [_button(tree.name, open_value(tree), CATEGORIES[tree.category]["weapons"].capitalize()) for tree in trees],
        "columns": 3,
    }


def _reset_dialog(tree: SkillTree) -> dict[str, Any]:
    return {
        "type": "minecraft:confirmation",
        "title": f"Reset the {tree.name} tree?",
        "pause": False,
        "after_action": "none",
        "body": {"type": "minecraft:plain_message", "contents": "Every node is locked again and its skill points come back."},
        "yes": _button("Reset", reset_value(tree)),
        "no": _button("Cancel", open_value(tree)),
    }


class TreeDialog(NamedTuple):
    dialog: dict[str, Any]  # nothing bought, no skill points: every node and every line dim
    nodes: list[tuple[int, Entry]]  # number of the node's component in the tree text (cell_path)
    links: list[tuple[int, str, str, str]]  # number of a piece of line's component, a pair of nodes it joins, its colour when lit


def _row_width(layout: Layout) -> int:
    """Px of a row of the tree text: its cells between two margins (TREE_MARGIN)."""
    return layout.columns * TREE_TILE + 2 * TREE_MARGIN_WIDTH


def build_dialog(tree: SkillTree, launcher_dialog: dict[str, Any]) -> TreeDialog:
    layout = tree.layout
    entry_at = {entry.cell: entry for entry in tree.entries}
    cells: list[dict[str, Any]] = []
    nodes: list[tuple[int, Entry]] = []
    links: list[tuple[int, str, str, str]] = []
    for row in range(layout.rows):
        blanks = TREE_MARGIN
        for column in range(layout.columns):
            cell = (column, row)
            if cell not in entry_at and cell not in layout.lines:
                blanks += TREE_BLANK
                continue
            if blanks:
                cells.append({"text": blanks})
                blanks = ""
            if cell in entry_at:
                nodes.append((len(cells), entry_at[cell]))
                cells.append(_base_view(tree, entry_at[cell]))
            else:
                line = layout.lines[cell]
                links.extend((len(cells), first, second, line.colour) for first, second in line.pairs)
                cells.append({"text": tree_connector(line.ends, tree.lines)})
        # the cells are two text lines tall: an empty line after each row
        cells.append({"text": blanks + TREE_MARGIN + "\n\n"})
    cells[-1]["text"] = cells[-1]["text"][:-1]  # the text ending in a line break already adds the last empty line

    dialog = {
        # a confirmation dialog only for its footer: its two buttons sit side by side at the
        # bottom (a multi_action has room for one button there), and Esc runs the second one
        "type": "minecraft:confirmation",
        "title": {"text": "", "extra": [
            {"text": f"{tree.name} Skill Tree"},
            {"text": "     Skill points: ", "color": "gray"},
            {"text": "0", "color": "green"},
        ]},
        # the game must keep running to answer the clicks, and the dialog stays open after one
        "pause": False,
        "after_action": "none",
        "body": [
            # no shadow: it would double every tile
            {"type": "minecraft:plain_message", "width": _row_width(layout) + 2 * PADDING,
             "contents": {"text": "", "font": F_TREE, "color": C_DIM, "shadow_color": 0, "extra": cells}},
        ],
        "yes": {
            "label": "Reset", "tooltip": "Lock every node again and take the skill points back", "width": BUTTON_WIDTH,
            "action": {"type": "minecraft:show_dialog", "dialog": _reset_dialog(tree)},
        },
        # Esc runs it too: back to the list
        "no": {"label": "Back", "width": BUTTON_WIDTH, "action": {"type": "minecraft:show_dialog", "dialog": launcher_dialog}},
    }
    return TreeDialog(dialog, nodes, links)


def shown(tree: SkillTree, built: TreeDialog, mastery: int, levels: dict[str, int], ultimate: int) -> dict[str, Any]:
    """The dialog weapons:tree/<category>/open sends to a player with that mastery level, those
    levels bought and that ultimate in use (mirror of the commands, for previews and checks)."""
    dialog = copy.deepcopy(built.dialog)
    points = free_points(tree, mastery, levels)
    dialog["title"]["extra"][2]["text"] = str(points)
    cells = dialog["body"][0]["contents"]["extra"]
    for index, entry in built.nodes:
        in_use = entry.node.kind == "ultimate" and ultimate == entry.style + 1
        cells[index] = node_view(tree, entry, levels.get(entry.key, 0), node_state(tree, entry, levels, points), in_use)
    for index, first, second, colour in built.links:
        if levels.get(first, 0) >= 1 and levels.get(second, 0) >= 1:
            cells[index]["color"] = colour
    return dialog


# ------------------------------------------------------------------ Layout check and preview


def _characters(component: dict[str, Any], font: str = "minecraft:default"):
    font = component.get("font", font)
    for char in component.get("text", ""):
        yield char, font
    for child in component.get("extra", []):
        yield from _characters(child, font)


def line_widths(metrics: FontMetrics, component: dict[str, Any], max_width: int) -> list[int]:
    """Width of each line of a dialog text, split the way Minecraft does (StringSplitter): at a
    line break; when a line gets wider than max_width, at its last space, or with no space
    before the character that does not fit. A text ending in a line break has a last empty line."""
    chars = list(_characters(component))
    lines: list[list[tuple[str, str]]] = []
    start = 0
    open_line = bool(chars)
    while start < len(chars):
        width, last_space, had_width = 0, None, False
        split, skip = None, 0
        for index in range(start, len(chars)):
            char, font = chars[index]
            if char == "\n":
                split, skip = index, 1
                break
            if char == " ":
                last_space = index
            advance = metrics.advance(font, char)
            width += advance
            if had_width and width > max_width:
                split, skip = (index, 0) if last_space is None else (last_space, 1)
                break
            had_width = had_width or advance != 0
        if split is None:
            lines.append(chars[start:])
            open_line = False
            break
        lines.append(chars[start:split])
        start = split + skip
        open_line = chars[split][0] == "\n"
    if open_line:
        lines.append([])
    return [sum(metrics.advance(font, char) for char, font in line) for line in lines]


def check_layout(metrics: FontMetrics, tree: SkillTree, built: TreeDialog):
    """Every row must be exactly as wide as the text area, or the client would wrap it and the
    cells would no longer line up. Checked with every node unlocked too: the tiles of the looks
    must all advance the same."""
    width = _row_width(tree.layout)
    everything = {entry.key: entry.node.levels for entry in tree.entries}
    try:
        for dialog in (built.dialog, shown(tree, built, 0, everything, 1)):
            body = dialog["body"][0]
            widths = line_widths(metrics, body["contents"], body["width"] - 2 * PADDING)
            if widths != [width, 0] * tree.layout.rows:
                raise ErrorMessage(f"Skill tree {tree.category!r}: the text lines are {widths} px wide, expected {tree.layout.rows} rows of {width} px each followed by an empty line. Is the font {F_TREE} of the resource pack up to date (build_resource_pack.bat)?")
    except MissingGlyph as error:
        raise ErrorMessage(f"Skill tree {tree.category!r}: {error}. Build the resource pack first (build_resource_pack.bat): it holds the font {F_TREE}.") from None


def preview_states(tree: SkillTree) -> list[tuple[int, dict[str, int], int]]:
    """Three players (mastery level, levels bought, ultimate in use): a new one who can afford
    an ultimate; one at the mastery cap who bought the whole first style, then the second as
    far as the points go; one with every level of every node, which costs more points than a
    player can have."""
    cap = MASTERY_MAX_LEVEL
    levels: dict[str, int] = {}
    ultimate = 0
    for style in (0, 1):
        bought = True
        while bought:
            bought = False
            for entry in tree.entries:
                if entry.style == style and node_state(tree, entry, levels, free_points(tree, cap, levels)) == AVAILABLE:
                    levels, ultimate = click(tree, entry, cap, levels, ultimate)
                    bought = True
    everything = {entry.key: entry.node.levels for entry in tree.entries}
    return [
        (-(-min(entry.node.cost for entry in tree.entries if entry.node.kind == "ultimate") // POINTS_PER_LEVEL), {}, 0),
        (cap, levels, 1),
        (-(-sum(entry.node.cost * entry.node.levels for entry in tree.entries) // POINTS_PER_LEVEL), everything, 3),
    ]


def preview(metrics: FontMetrics, tree: SkillTree, built: TreeDialog) -> Image.Image:
    """The tree of the three players of preview_states, side by side."""
    return grid([[draw_text(metrics, shown(tree, built, *state)["body"][0]["contents"]) for state in preview_states(tree)]])


def overview(metrics: FontMetrics, trees: list[tuple[SkillTree, TreeDialog]]) -> Image.Image:
    """Every tree with everything bought, three in a row: the shapes next to each other."""
    images = [draw_text(metrics, shown(tree, built, *preview_states(tree)[-1])["body"][0]["contents"]) for tree, built in trees]
    return grid([images[start : start + 3] for start in range(0, len(images), 3)])
