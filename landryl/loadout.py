"""The loadout of a category (module weapons:loadout): the text of its dialog, in columns.

On top, side by side, the four slots: the three of the abilities (Left click, Q, F) and the
ultimate's (Shift). Each is a tile of the skill tree, an empty socket or the tile of what it
holds with its icon over it, with its key under it and the name of what it holds. Under them a
column for each style of the skill tree, its name on top: its ultimate, then its abilities,
each the tile of its node with its icon over it and its name under it.

A click chooses a slot, or an ability or an ultimate that is bought (it turns white); the
second click says where it goes: an ability onto a slot (or a slot onto an ability), an
ultimate onto the Shift slot, and two slots of abilities swap what they hold. A piece has a
look for each state of the player (Piece.looks): the commands append the one of the player's.

Every line of the text is exactly as wide as the three columns together (the four slots fill
the same width), or the client would wrap it: each piece is a column or a slot wide (checked
with the fonts).
"""
from __future__ import annotations

from typing import Any, NamedTuple

from .font import FontMetrics
from .icons import F_ICONS, PICKER_LINES, picker_cell, space, tile_cell
from .abilities import cost_lines
from .tree import C_DIM, PADDING, dim, icon_colour, line_widths

__all__ = ["ABILITY_STATES", "ULTIMATE_STATES", "CHOSEN", "Piece", "Layout", "about", "layout", "compose", "body_width", "slot_states"]

# the states of an ability: not bought, bought and in no slot, in slot 1-3, chosen
ABILITY_STATES = ("locked", "free", "on1", "on2", "on3", "chosen")
# of an ultimate: not bought, bought, in use, chosen
ULTIMATE_STATES = ("locked", "free", "in_use", "chosen")
CHOSEN = "#FFFFFF"  # the colour of what was chosen with a first click
MIN_COLUMN = 96  # px
COLUMN_MARGIN = 8  # px between the longest name and the next column
SLOT_MARGIN = 6  # px between the longest name and the next slot


def about(category: str, entry, colour: str) -> dict[str, Any]:
    """Name and text of a node, for a hover text; for an ability, what casting it costs too."""
    extra = [{"text": entry.node.name, "color": colour, "bold": True}, {"text": f"\n{entry.node.text}", "color": "white"}]
    if entry.node.kind == "ability":
        extra.extend(cost_lines(category, entry.key, entry.node.cost))
    return {"text": "", "extra": extra}


def slot_states(slot: int, count: int) -> list[str]:
    """The states of a slot (1-3 of the abilities, 4 the ultimate's): what it holds (the
    ability number, or the style of the ultimate in use; 0 nothing) and, with "*", chosen.
    `count`: the abilities of the category."""
    held = range(count + 1) if slot < 4 else range(4)
    return [f"{number}{mark}" for number in held for mark in ("", "*")]


class Piece(NamedTuple):
    """One state-dependent piece of the text: `ref` ("slot", 1-4), ("key", 1-4) (the key under
    a slot: states "" and "*"), ("ability", key) or ("ultimate", key)."""

    ref: tuple[str, Any]
    looks: dict[str, dict[str, Any]]  # state → component


class Layout(NamedTuple):
    width: int  # px of the text area (the dialog body adds PADDING on each side)
    pieces: list[dict[str, Any] | Piece]  # in order; a dict is the same for every player


def _cell(metrics: FontMetrics, width: int, parts: list[dict[str, Any]], hover: dict | None = None, click: int | None = None) -> dict[str, Any]:
    made: dict[str, Any] = {"text": "", "extra": parts}
    if hover is not None:
        made["hover_event"] = {"action": "show_text", "value": hover}
    if click is not None:
        made["click_event"] = {"action": "run_command", "command": f"trigger weapons.loadout set {click}"}
    measured = line_widths(metrics, made, 10 ** 6)
    if measured != [width]:
        raise ValueError(f"loadout piece {parts!r}: {measured} px wide, expected {width}")
    return made


def _name(metrics: FontMetrics, width: int, name: str, colour: str, underlined: bool = False) -> list[dict[str, Any]]:
    text_width = metrics.width(name)
    left = (width - text_width) // 2
    named: dict[str, Any] = {"text": name, "color": colour}
    if underlined:
        named["underlined"] = True
    return [{"text": space(left), "font": F_ICONS}, named, {"text": space(width - left - text_width), "font": F_ICONS}]


def _hint(text: str, colour: str) -> dict[str, Any]:
    return {"text": f"\n\n{text}", "color": colour}


def layout(metrics: FontMetrics, category: str, styles: list[tuple[str, str]], ultimates: list[Any], columns: list[list[Any]],
           numbered: list[Any], slot_keys: list[str], values: dict[tuple[str, Any], int]) -> Layout:
    """The text of the loadout of a category: `styles` (name, colour); `ultimates` the ultimate
    of each style; `columns` the abilities of each style; `numbered` the abilities by their
    number (1 first); `slot_keys` the keys of the four slots; `values` the weapons.loadout value
    a click on each piece sends, by ("slot", 1-4), ("ability", key), ("ultimate", key)."""
    def colour_of(entry) -> str:
        return styles[entry.style][1]

    names = [name for name, _ in styles] + [entry.node.name for entry in [*ultimates, *numbered]]
    widest = max(metrics.width(name) for name in names + slot_keys + ["Empty", "None"])
    column = max(MIN_COLUMN, widest + COLUMN_MARGIN, -(-4 * (widest + SLOT_MARGIN) // 3))
    column += -column % 8  # four slots of 3/4 of a column, each an even number of px (tiles are centred on a whole px)
    slot_width = column * 3 // 4
    total = 3 * column
    blank = {"text": space(column), "font": F_ICONS}
    pieces: list[dict[str, Any] | Piece] = []

    # --- the slots: tiles, keys, names
    slot_tiles, slot_keys_row, slot_names = [], [], []
    for slot in range(1, 5):
        key_name = slot_keys[slot - 1]
        kind = "ability" if slot < 4 else "ultimate"
        click = values[("slot", slot)]
        tile_looks, name_looks = {}, {}
        for state in slot_states(slot, len(numbered)):
            number, chosen = int(state.rstrip("*")), state.endswith("*")
            if slot < 4:
                held = numbered[number - 1] if number else None
                todo = "Click it, then an ability to put it here, or another slot to swap them." if not chosen else \
                    "Chosen: click an ability to put it here, another slot to swap them, or Empty."
            else:
                held = ultimates[number - 1] if number else None
                todo = "Click it, then an ultimate to put it in use." if not chosen else "Chosen: click an ultimate to put it in use."
            if held is None:
                head = {"text": "", "extra": [{"text": key_name, "color": "white", "bold": True}, {"text": "\nNothing here." if slot < 4 else "\nNo ultimate in use.", "color": "gray"}]}
                tile = tile_cell(kind, "ready" if chosen else "hollow", slot_width, CHOSEN if chosen else C_DIM)
                name = _name(metrics, slot_width, "Empty" if slot < 4 else "None", "dark_gray")
            else:
                head = {"text": "", "extra": [about(category, held, colour_of(held)), {"text": f"\n\nOn {key_name}." if slot < 4 else "\n\nIn use: hold Shift to cast it.", "color": "green"}]}
                tile_colour = CHOSEN if chosen else colour_of(held)
                tile = picker_cell(category, held.key, kind, "active", slot_width, tile_colour, icon_colour("active", tile_colour))
                name = _name(metrics, slot_width, held.node.name, CHOSEN if chosen else colour_of(held))
            hover = {"text": "", "extra": [head, _hint(todo, "white" if chosen else "yellow")]}
            tile_looks[state] = _cell(metrics, slot_width, tile, hover, click)
            name_looks[state] = _cell(metrics, slot_width, name, hover, click)
        slot_tiles.append(Piece(("slot", slot), tile_looks))
        slot_names.append(Piece(("slot", slot), name_looks))
        key_hover = {"text": f"The slot of {key_name}", "color": "gray"}
        slot_keys_row.append(Piece(("key", slot), {
            "": _cell(metrics, slot_width, _name(metrics, slot_width, key_name, "gray"), key_hover, click),
            "*": _cell(metrics, slot_width, _name(metrics, slot_width, key_name, CHOSEN, True), key_hover, click),
        }))
    pieces += slot_tiles
    pieces.append({"text": "\n" * PICKER_LINES["ultimate"]})
    pieces += slot_keys_row
    pieces.append({"text": "\n"})
    pieces += slot_names
    pieces.append({"text": "\n\n\n"})

    # --- the styles: their names, their ultimates, their abilities
    pieces += [_cell(metrics, column, _name(metrics, column, name, colour)) for name, colour in styles]
    pieces.append({"text": "\n\n"})

    def node_pieces(entry, kind: str) -> tuple[Piece, Piece]:
        colour = colour_of(entry)
        tile_looks, label_looks = {}, {}
        for state in ABILITY_STATES if kind == "ability" else ULTIMATE_STATES:
            if state == "locked":
                look, tile_colour, label_colour = "hollow", C_DIM, "dark_gray"
                status = _hint("Buy it in the skill tree first.", "red")
            elif state == "free":
                look, tile_colour, label_colour = "filled", dim(colour), colour
                status = _hint("Click it, then a slot to put it there." if kind == "ability" else "Click it, then the Shift slot to put it in use.", "yellow")
            elif state == "chosen":
                look, tile_colour, label_colour = "active", CHOSEN, CHOSEN
                status = _hint("Chosen: click a slot to put it there." if kind == "ability" else
                               "Chosen: click the Shift slot to put it in use (the super starts again from empty).", "white")
            else:
                look, tile_colour, label_colour = "active", colour, colour
                status = _hint(f"On {slot_keys[int(state[2]) - 1]}: click it, then another slot to move it." if kind == "ability" else "In use (Shift).", "green")
            hover = {"text": "", "extra": [about(category, entry, colour), status]}
            click = None if state == "locked" else values[(kind, entry.key)]
            tile_looks[state] = _cell(metrics, column, picker_cell(category, entry.key, kind, look, column, tile_colour, icon_colour(look, tile_colour)), hover, click)
            label_looks[state] = _cell(metrics, column, _name(metrics, column, entry.node.name, label_colour, state not in ("locked", "free")), hover, click)
        return Piece((kind, entry.key), tile_looks), Piece((kind, entry.key), label_looks)

    rows = [("ultimate", ultimates)] + [("ability", [column_entries[row] if row < len(column_entries) else None for column_entries in columns])
                                        for row in range(max(len(column_entries) for column_entries in columns))]
    for row_index, (kind, row) in enumerate(rows):
        tiles: list[dict[str, Any] | Piece] = []
        labels: list[dict[str, Any] | Piece] = []
        for entry in row:
            if entry is None:
                tiles.append(blank)
                labels.append(blank)
                continue
            tile_piece, label_piece = node_pieces(entry, kind)
            tiles.append(tile_piece)
            labels.append(label_piece)
        pieces += tiles
        pieces.append({"text": "\n" * PICKER_LINES[kind]})  # the tile covers these lines: the names under it
        pieces += labels
        if row_index < len(rows) - 1:
            pieces.append({"text": "\n\n"})
    return Layout(total, pieces)


def compose(built: Layout, states: dict[tuple[str, Any], str]) -> dict[str, Any]:
    """The text a player in these states (Piece.ref → state; a slot or a key not given: "0",
    "", a node: "locked") sees (previews and checks)."""
    def state_of(piece: Piece) -> str:
        defaults = {"slot": "0", "key": "", "ability": "locked", "ultimate": "locked"}
        return states.get(piece.ref, defaults[piece.ref[0]])

    extra = [piece.looks[state_of(piece)] if isinstance(piece, Piece) else piece for piece in built.pieces]
    return {"text": "", "extra": extra}


def body_width(built: Layout) -> int:
    return built.width + 2 * PADDING
