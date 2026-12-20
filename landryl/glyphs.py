"""Vanilla enchantments, and the glyphs of the weapons:* fonts.

Both tools/build_resource_pack.py (which draws the glyphs into the resource pack) and the
data pack build (which writes them into tooltips and skill tree dialogs) use this module, so
codepoints match.
Enchantment ids, and their English names, are read from the game jar.
"""

import json
import math
import re
import zipfile
from functools import cached_property
from pathlib import Path

from PIL import Image

__all__ = [
    "Vanilla", "F_ENCHANT_ICON", "F_ENCHANT_LABEL", "F_ELEMENT",
    "EMPTY_LABEL", "ELEMENT_CHARS", "abbreviation", "draw_label", "draw_element_icon",
    "F_TREE", "TREE_TILE", "TREE_BLANK", "TREE_MARGIN", "TREE_MARGIN_WIDTH", "TREE_KINDS", "TREE_LOOKS", "TREE_LINES", "TREE_MAX_LEVELS",
    "tree_connector", "tree_end", "tree_node", "tree_font",
]

F_ENCHANT_ICON = "weapons:enchantment/icon"
F_ENCHANT_LABEL = "weapons:enchantment/label"
F_ELEMENT = "weapons:element"  # Light, Darkness and Elemental icons (the base elements are the tooltip GUI's)
ELEMENT_CHARS = {"light": "\ue000", "darkness": "\ue001", "elemental": "\ue002"}

ENCHANT_ICON_START = 0xE100
ENCHANT_LABEL_START = 0xE200
EMPTY_LABEL = chr(0xE2FF)

# Pixel letters of the requirement labels (STR, DEX…): 5 rows, proportional width.
# S T R D E X I N F A G are copied from the sprite of the tooltip GUI, the others drawn in the same style.
LETTERS = {
    "A": ".#./#.#/#.#/###/#.#",
    "B": "##./#.#/##./#.#/##.",
    "C": ".##/#../#../#../.##",
    "D": "##./#.#/#.#/#.#/##.",
    "E": "###/#../##./#../###",
    "F": "###/#../##./#../#..",
    "G": ".#../#.#./#.../#.##/.#.#",
    "H": "#.#/#.#/###/#.#/#.#",
    "I": "#/#/#/#/#",
    "J": "..#/..#/..#/#.#/.#.",
    "K": "#.#/#.#/##./#.#/#.#",
    "L": "#../#../#../#../###",
    "M": "#...#/##.##/#.#.#/#...#/#...#",
    "N": "#..#/##.#/#.##/#..#/#..#",
    "O": ".#./#.#/#.#/#.#/.#.",
    "P": "##./#.#/##./#../#..",
    "Q": ".#./#.#/#.#/##./.##",
    "R": "###/#.#/##./#.#/#.#",
    "S": "###/#../###/..#/###",
    "T": "###/.#./.#./.#./.#.",
    "U": "#.#/#.#/#.#/#.#/###",
    "V": "#.#/#.#/#.#/#.#/.#.",
    "W": "#...#/#...#/#.#.#/##.##/#...#",
    "X": "#.#/#.#/.#./#.#/#.#",
    "Y": "#.#/#.#/.#./.#./.#.",
    "Z": "###/..#/.#./#../###",
}
# label colors: border top/upper sides, border bottom/lower sides, fill, letters
LABEL_ACTIVE = ((80, 53, 45), (43, 24, 24), (86, 67, 67), (255, 255, 255))
LABEL_INACTIVE = ((80, 53, 45), (43, 24, 24), (77, 77, 77), (128, 128, 128))
SKIPPED_WORDS = {"of", "the"}


def abbreviation(enchantment: str) -> str:
    """Three-letter label: SHArpness, Fire ASpect, Projectile PRotection, Bane of ARthropods."""
    words = [w for w in enchantment.split("_") if w not in SKIPPED_WORDS]
    text = words[0][:3] if len(words) == 1 else words[0][0] + words[1][:2]
    return text.upper()


def draw_label(text: str, active: bool = True, min_text_width: int = 0) -> Image.Image:
    """Label box like the STR/DEX… ones of the tooltip GUI: border, fill, 3x5-ish pixel letters."""
    top, bottom, fill, ink = LABEL_ACTIVE if active else LABEL_INACTIVE
    glyphs = [[row for row in LETTERS[c].split("/")] for c in text]
    text_width = max(min_text_width, sum(len(g[0]) for g in glyphs) + max(0, len(glyphs) - 1))
    width, height = text_width + 4, 9
    image = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    px = image.load()
    for x in range(1, width - 1):
        px[x, 0] = top + (255,)
        px[x, height - 1] = bottom + (255,)
    for y in range(1, height - 1):
        side = top if y <= 5 else bottom
        px[0, y] = side + (255,)
        px[width - 1, y] = side + (255,)
        for x in range(1, width - 1):
            px[x, y] = fill + (255,)
    x = 2 + (text_width - (sum(len(g[0]) for g in glyphs) + max(0, len(glyphs) - 1))) // 2
    for glyph in glyphs:
        for y, row in enumerate(glyph):
            for dx, cell in enumerate(row):
                if cell == "#":
                    px[x + dx, 2 + y] = ink + (255,)
        x += len(glyph[0]) + 1
    return image


# Element icons in the style of tooltip/attribute/sprite: 16x16 cells, light outline above
# the middle, dark outline below, lower half of the fill one shade darker.
ICON_OUTLINE_TOP = (80, 53, 45)
ICON_OUTLINE_BOTTOM = (43, 24, 24)
ELEMENT_COLOURS = {
    "earth": ((0, 170, 0), (0, 120, 0)), "thunder": ((255, 255, 85), (204, 204, 0)),
    "water": ((0, 196, 230), (0, 130, 153)), "fire": ((255, 85, 85), (191, 63, 63)),
    "air": ((250, 252, 249), (166, 166, 166)),
}


def _render_icon(mask: set[tuple[int, int]], colour) -> Image.Image:
    image = Image.new("RGBA", (16, 16), (0, 0, 0, 0))
    px = image.load()
    ys = [y for _, y in mask]
    middle = (min(ys) + max(ys)) / 2
    for x, y in mask:
        light, shade = colour(x, y)
        px[x, y] = (*(shade if y > middle + 0.5 else light), 255)
    for x in range(16):
        for y in range(16):
            if (x, y) not in mask and any((x + dx, y + dy) in mask for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1))):
                px[x, y] = (*(ICON_OUTLINE_BOTTOM if y > middle else ICON_OUTLINE_TOP), 255)
    return image


def draw_element_icon(element: str) -> Image.Image:
    """16x16 icon of light (sun), darkness (crescent) or elemental (the five element colours)."""
    cells = [(x, y) for x in range(16) for y in range(16)]
    if element == "light":
        mask = {(x, y) for x, y in cells if math.hypot(x - 7, y - 7) <= 2.6}
        for dx, dy in ((0, 1), (1, 0), (0, -1), (-1, 0)):
            mask |= {(7 + dx * k, 7 + dy * k) for k in (4, 5, 6)}
        for dx, dy in ((1, 1), (1, -1), (-1, 1), (-1, -1)):
            mask |= {(7 + dx * k, 7 + dy * k) for k in (3, 4)}
        return _render_icon(mask, lambda x, y: ((255, 250, 205), (230, 195, 80)))
    if element == "darkness":
        mask = {(x, y) for x, y in cells if math.hypot(x - 6.5, y - 7) <= 6.0 and math.hypot(x - 9.2, y - 5.6) > 4.9}
        return _render_icon(mask, lambda x, y: ((155, 85, 210), (95, 45, 140)))
    if element == "elemental":
        order = ["earth", "thunder", "air", "water", "fire"]  # clockwise from the top
        mask = {(x, y) for x, y in cells if math.hypot(x - 6.5, y - 6.5) <= 5.6}

        def colour(x: int, y: int):
            dx, dy = x - 6.5, y - 6.5
            if math.hypot(dx, dy) <= 1.6:
                return (255, 255, 255), (255, 255, 255)
            angle = (math.atan2(dx, -dy) + math.pi / 5) % (2 * math.pi)
            return ELEMENT_COLOURS[order[int(angle // (2 * math.pi / 5))]]

        return _render_icon(mask, colour)
    raise ValueError(f"no icon for {element!r}")


# Skill tree tiles (font weapons:tree, drawn in dialogs by landryl/tree.py). A grid cell is 18x18:
# two text lines of 9 px, so rows touch. Every tile is white and gray, coloured by the text
# colour.
# - A bitmap character advances by its width + 1, measured up to its last column with a pixel:
#   every tile has a pixel there (alpha 1, which the text shader does not draw), so a tile of
#   s px advances s + 1.
# - A node larger than a cell (TREE_KINDS) is centred on its cell and hangs over the cells
#   around. tree_node gives the characters that put it there and advance 18 px in all. On the
#   way the text gets up to 6 px wider than the cells so far: every row starts and ends with
#   TREE_MARGIN, so that such a node fits in the first and in the last column.
# - The end of a line next to a node stops where the node begins (tree_end), so a line and a
#   node never overlap: which of the two is drawn on top depends on their order in the text.
F_TREE = "weapons:tree"
TREE_TILE = 18
TREE_BLANK = "\ue000"  # empty cell
TREE_SHIFTS = {-1: "\ue001", -3: "\ue002", -4: "\ue003", -6: "\ue004", -7: "\ue005", 7: "\ue006"}  # px: character
TREE_MARGIN_WIDTH = 7
TREE_MARGIN = TREE_SHIFTS[TREE_MARGIN_WIDTH]
# kind of node: size in px. Shapes: eight-pointed star, hexagon, square with cut corners,
# diamond, circle, quatrefoil
TREE_KINDS = {"ultimate": 30, "ability": 24, "moveset": 18, "effect": 18, "passive": 18, "keystone": 18}
TREE_MAX_LEVELS = 5
# hollow: cannot be bought; ready: can be bought; filled: unlocked; active: the ultimate in use;
# level<n>: a passive with n levels bought
TREE_LOOKS = ("hollow", "ready", "filled", "active", *(f"level{count}" for count in range(1, TREE_MAX_LEVELS + 1)))
TREE_LINES = ("plain", "heavy", "tube")  # 2 px, 4 px, 4 px with a dark core
TREE_GAPS = sorted({(size - TREE_TILE) // 2 for size in TREE_KINDS.values()})  # px a node hangs over the cell next to it
TREE_LINE_START = 0xE100  # + 256 * line style + end towards north + 4 * east + 16 * south + 64 * west
TREE_NODE_START = 0xE800  # + 16 * kind + look
TREE_EDGE = (56, 56, 56, 255)  # dark outline of lines and nodes
TREE_SOCKET = (40, 40, 40, 255)  # inside of a node that is not unlocked
TREE_DIGITS = {  # 3x5, the level bought of a passive
    1: (".#.", "##.", ".#.", ".#.", "###"),
    2: ("###", "..#", "###", "#..", "###"),
    3: ("###", "..#", "###", "..#", "###"),
    4: ("#.#", "#.#", "###", "..#", "..#"),
    5: ("###", "#..", "###", "..#", "###"),
}


def tree_end(kind: str | None = None) -> int:
    """End of a line: towards another piece of line (no kind) or a node of that kind. 0 is a
    side with no line."""
    return 1 if kind is None else 1 + TREE_GAPS.index((TREE_KINDS[kind] - TREE_TILE) // 2)


def _line_code(ends: tuple[int, int, int, int]) -> int:
    if len(ends) != 4 or any(end not in range(len(TREE_GAPS) + 1) for end in ends) or sum(1 for end in ends if end) < 2:
        raise ValueError(f"a piece of line has four ends (north, east, south, west), at least two of them open, not {ends}")
    north, east, south, west = ends
    return north + 4 * east + 16 * south + 64 * west


def tree_connector(ends: tuple[int, int, int, int], line: str) -> str:
    """Text of the piece of line with those ends (tree_end) towards north, east, south and west."""
    return TREE_SHIFTS[-1] + chr(TREE_LINE_START + 256 * TREE_LINES.index(line) + _line_code(ends))


def _looks(kind: str) -> tuple[str, ...]:
    """Looks a node of that kind can have."""
    return ("hollow", "ready", "filled") + (("active",) if kind == "ultimate" else TREE_LOOKS[4:] if kind == "passive" else ())


def _node_char(kind: str, look: str) -> str:
    if look not in _looks(kind):
        raise ValueError(f"a node of kind {kind} has no look {look!r}")
    return chr(TREE_NODE_START + 16 * list(TREE_KINDS).index(kind) + TREE_LOOKS.index(look))


def tree_node(kind: str, look: str) -> str:
    """Text of the node, centred on its cell."""
    over = (TREE_KINDS[kind] - TREE_TILE) // 2
    return TREE_SHIFTS[-1 - over] + _node_char(kind, look) + (TREE_SHIFTS[-over] if over else "")


def _gray(value: int) -> tuple[int, int, int, int]:
    return (value, value, value, 255)


def _tree_tile(pixels: dict[tuple[int, int], tuple[int, int, int, int]], size: int = TREE_TILE) -> Image.Image:
    image = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    for position, colour in pixels.items():
        image.putpixel(position, colour)
    corner = (size - 1, size - 1)
    if image.getpixel(corner)[3] == 0:
        image.putpixel(corner, (0, 0, 0, 1))  # sets the advance
    return image


def _around(cell: tuple[int, int]) -> list[tuple[int, int]]:
    """The eight cells around: outlines stay solid along diagonals."""
    x, y = cell
    return [(x + dx, y + dy) for dx in (-1, 0, 1) for dy in (-1, 0, 1) if dx or dy]


def _arms(ends: tuple[int, int, int, int], half: int) -> list[tuple[set[tuple[int, int]], range, bool]]:
    """For each open end: the cells of a line 2 * half px wide from the middle of the tile to
    that end, the range it covers along its direction, and whether it is vertical."""
    low, high = TREE_TILE // 2 - half, TREE_TILE // 2 + half - 1
    across = range(low, high + 1)
    arms = []
    for index, end in enumerate(ends):
        if end:
            gap = TREE_GAPS[end - 1]
            along = range(gap, high + 1) if index in (0, 3) else range(low, TREE_TILE - gap)
            vertical = index in (0, 2)
            arms.append(({(a, b) if vertical else (b, a) for a in across for b in along}, along, vertical))
    return arms


def draw_tree_connector(ends: tuple[int, int, int, int], line: str) -> Image.Image:
    """Line from the middle of the tile to each open end, with a dark outline along it. An end
    next to a large node stops short of the side of the tile, by what the node hangs over."""
    wide = line != "plain"
    pixels: dict[tuple[int, int], tuple[int, int, int, int]] = {}
    body: set[tuple[int, int]] = set()
    for cells, along, vertical in _arms(ends, 2 if wide else 1):
        body |= cells
        # no outline past an open end: there the line goes on, or meets the outline of a node
        for x, y in (cell for core in cells for cell in _around(core)):
            if (y if vertical else x) in along and x in range(TREE_TILE) and y in range(TREE_TILE):
                pixels[x, y] = TREE_EDGE
    core = set().union(*(cells for cells, _, _ in _arms(ends, 1)))
    for cell in body:
        if line == "tube":
            pixels[cell] = TREE_SOCKET if cell in core else _gray(255)
        else:
            pixels[cell] = _gray(255 if cell in core else 200)
    return _tree_tile(pixels)


def _tree_shape(kind: str) -> set[tuple[int, int]]:
    """Cells of the node. Every shape reaches the middle of the four sides, where lines arrive."""
    size = TREE_KINDS[kind]
    center, radius = (size - 1) / 2, size / 2
    cells = [(x, y, abs(x - center), abs(y - center)) for x in range(size) for y in range(size)]
    if kind == "ultimate":  # a square over a diamond
        return {(x, y) for x, y, dx, dy in cells if dx + dy <= radius or max(dx, dy) <= radius * 0.66}
    if kind == "ability":  # hexagon with a point up and one down
        return {(x, y) for x, y, dx, dy in cells if dx / 2 + dy <= radius}
    if kind == "moveset":
        return {(x, y) for x, y, dx, dy in cells if dx + dy <= radius * 1.56}
    if kind == "effect":
        return {(x, y) for x, y, dx, dy in cells if dx + dy <= radius}
    if kind == "keystone":  # four lobes around a square
        return {(x, y) for x, y, dx, dy in cells if max(dx, dy) <= 3.6 or math.hypot(max(dx, dy) - 5.3, min(dx, dy)) <= 3.9}
    return {(x, y) for x, y, dx, dy in cells if math.hypot(dx, dy) <= radius + 0.05}


def draw_tree_node(kind: str, look: str) -> Image.Image:
    size = TREE_KINDS[kind]
    center = (size - 1) / 2
    shape = _tree_shape(kind)
    edge = {cell for cell in shape if any(near not in shape for near in _around(cell))}
    rim = {cell for cell in shape - edge if any(near in edge for near in _around(cell))}
    if size > TREE_TILE:  # a rim 2 px wide on the large nodes
        rim |= {cell for cell in shape - edge - rim if any(near in rim for near in _around(cell))}
    pixels = {cell: TREE_EDGE for cell in edge}
    for x, y in shape - edge:
        distance = abs(x - center) + abs(y - center)
        if look in ("hollow", "ready"):
            if (x, y) in rim:
                pixels[x, y] = _gray(255 if look == "ready" else 210)
            elif look == "ready" and distance <= size / 9:
                pixels[x, y] = _gray(255)  # spark in the socket
            else:
                pixels[x, y] = TREE_SOCKET
        elif (x, y) in rim:
            pixels[x, y] = _gray(255 if x + y < size - 1 else 170)  # light from the top left
        elif look == "active" and size / 6 < distance <= size / 6 + 2.5:
            pixels[x, y] = TREE_SOCKET  # dark diamond around a bright heart
        else:
            pixels[x, y] = _gray(255 if look == "active" and distance <= size / 6 else 222)
    if look.startswith("level"):
        for row, dots in enumerate(TREE_DIGITS[int(look[5:])]):
            for column, dot in enumerate(dots):
                if dot == "#":
                    pixels[size // 2 - 2 + column, size // 2 - 3 + row] = TREE_SOCKET
    return _tree_tile(pixels, size)


def _sheet(tiles: list[list[tuple[str, Image.Image] | None]], size: int) -> tuple[Image.Image, list[str]]:
    """Rows of (character, tile) as one texture and the `chars` of its bitmap provider."""
    columns = max(len(row) for row in tiles)
    sheet = Image.new("RGBA", (columns * size, len(tiles) * size), (0, 0, 0, 0))
    chars = [["\u0000"] * columns for _ in tiles]
    for y, row in enumerate(tiles):
        for x, tile in enumerate(row):
            if tile is not None:
                chars[y][x] = tile[0]
                sheet.paste(tile[1], (x * size, y * size))
    return sheet, ["".join(row) for row in chars]


def tree_font() -> tuple[dict[str, Image.Image], dict]:
    """The weapons:tree font and its textures by file name (in textures/font/tree/)."""
    textures: dict[str, Image.Image] = {}
    providers: list[dict] = [{"type": "space", "advances": {TREE_BLANK: TREE_TILE, **{char: shift for shift, char in TREE_SHIFTS.items()}}}]

    def add(name: str, tiles: list[list[tuple[str, Image.Image] | None]], size: int):
        textures[f"{name}.png"], chars = _sheet(tiles, size)
        # the tile starts (size - 18) / 2 px above its text line (ascent 7: at its top)
        providers.append({"type": "bitmap", "file": f"weapons:font/tree/{name}.png", "height": size, "ascent": 7 + (size - TREE_TILE) // 2, "chars": chars})

    ends = range(len(TREE_GAPS) + 1)
    for line in TREE_LINES:
        rows = []
        for west in ends:
            for south in ends:
                row = []
                for east in ends:
                    for north in ends:
                        found = (north, east, south, west)
                        row.append((tree_connector(found, line)[-1], draw_tree_connector(found, line)) if sum(1 for end in found if end) >= 2 else None)
                rows.append(row)
        add(f"lines_{line}", rows, TREE_TILE)
    for size in sorted(set(TREE_KINDS.values())):
        kinds = [kind for kind, found in TREE_KINDS.items() if found == size]
        add(f"nodes_{size}", [[(_node_char(kind, look), draw_tree_node(kind, look)) if look in _looks(kind) else None for look in TREE_LOOKS] for kind in kinds], size)
    return textures, {"providers": providers}


class Vanilla:
    """Registries and English names of the game version, read from its client jar."""

    def __init__(self, jar: Path):
        self.jar = Path(jar)
        if not self.jar.is_file():
            raise FileNotFoundError(f"Game jar not found: {self.jar}")

    @cached_property
    def _names(self) -> list[str]:
        with zipfile.ZipFile(self.jar) as archive:
            return archive.namelist()

    @cached_property
    def _lang(self) -> dict[str, str]:
        with zipfile.ZipFile(self.jar) as archive:
            return json.loads(archive.read("assets/minecraft/lang/en_us.json"))

    def _list(self, pattern: str) -> list[str]:
        return sorted(m.group(1) for name in self._names if (m := re.fullmatch(pattern, name)))

    @cached_property
    def enchantments(self) -> list[str]:
        found = self._list(r"data/minecraft/enchantment/([a-z_]+)\.json")
        labels = [abbreviation(e) for e in found]
        duplicates = {label for label in labels if labels.count(label) > 1}
        if duplicates:
            raise ValueError(f"Enchantment labels are not unique: {sorted(duplicates)}")
        return found

    def enchantment_name(self, enchantment: str) -> str:
        return self._lang[f"enchantment.minecraft.{enchantment}"]

    def enchantment_slots(self, enchantment: str) -> list[str]:
        """The equipment slot groups an enchantment acts in (its `slots`)."""
        with zipfile.ZipFile(self.jar) as archive:
            return json.loads(archive.read(f"data/minecraft/enchantment/{enchantment}.json"))["slots"]

    def enchantment_icon(self, enchantment: str) -> str:
        return chr(ENCHANT_ICON_START + self.enchantments.index(enchantment))

    def enchantment_label(self, enchantment: str) -> str:
        return chr(ENCHANT_LABEL_START + self.enchantments.index(enchantment))

