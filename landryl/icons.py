"""The icons of the abilities and ultimates (art/hud/icons, white on transparent) in text: the
font weapons:icons, written into the resource pack by the build before the skill trees are laid
out (landryl/tree.py measures with it). Three sizes of each icon:

- `tree_icon`: drawn over the tile of its node in a skill tree (landryl/glyphs.py: a node's tile
  is centred 8 px right of where its cell starts and 9 px below the top of its text line). It
  comes right after the tile, from the end of the cell, and brings the pen back there: the rows
  of the tree keep their widths.
- `label_icon`: in front of a name in a button or a line of text, a little taller than the
  letters.
- `picker_cell`: a node tile of the skill tree with the icon over it, centred in a column of the
  loadout (module weapons:loadout). The tile's top is the top of its text line; it takes
  PICKER_LINES text lines. `tile_cell`: the tile alone (an empty slot).

And spaces (`space`) that move the pen by any number of px.
"""
from __future__ import annotations

import json
import shutil
from pathlib import Path

from PIL import Image

from .abilities import ABILITIES, ULTIMATES
from .glyphs import draw_tree_node

__all__ = ["F_ICONS", "TREE_ICON_SIZES", "LABEL_ICON_SIZE", "PICKER_SIZES", "PICKER_LOOKS", "PICKER_LINES", "space", "tree_icon", "label_icon", "picker_cell", "tile_cell", "write_icons"]

ICONS = Path(__file__).resolve().parents[1] / "art" / "hud" / "icons"
F_ICONS = "weapons:icons"
TREE_ICON_SIZES = {"ultimate": 16, "ability": 12}  # px, inside the rim of the 30 and 24 px tiles
LABEL_ICON_SIZE = 9
PICKER_SIZES = {"ability": (24, 12), "ultimate": (30, 16)}  # px: the tile, the icon over it
PICKER_LOOKS = ("hollow", "filled", "active", "ready")  # landryl/glyphs.py draw_tree_node
PICKER_LINES = {"ability": 3, "ultimate": 4}  # text lines of 9 px the tile covers
OVERSAMPLE = 4  # texture pixels for a GUI pixel
TILE_CENTRE_X = 8  # px right of where the cell starts (landryl/glyphs.py tree_node)
TILE_CENTRE_Y = 9  # px below the top of the text line
CELL = 18  # landryl/glyphs.py TREE_TILE
START = 0xE000  # + 3 * icon + 0 tree, 1 label, 2 picker
TILE_START = 0xE800  # + 8 * kind + look (PICKER_SIZES, PICKER_LOOKS)
SPACE_START = 0xF000


def _keys() -> list[tuple[str, str, str]]:
    """(category, key, kind) of every icon, in a fixed order: the order of the characters."""
    keys = []
    for category, abilities in ABILITIES.items():
        keys += [(category, key, "ability") for key in abilities]
        keys += [(category, key, "ultimate") for key in ULTIMATES[category]]
    return keys


def _index(category: str, key: str) -> int:
    for index, (found_category, found_key, _) in enumerate(_keys()):
        if (found_category, found_key) == (category, key):
            return index
    raise KeyError(f"no icon for {category}/{key}")


def space(advance: int) -> str:
    """Characters of weapons:icons that move the pen by `advance` px (powers of two)."""
    text, left = "", abs(advance)
    power = 64
    while left:
        while power > left:
            power >>= 1
        text += chr(SPACE_START + power.bit_length() * 2 + (0 if advance > 0 else 1))
        left -= power
    return text


def tree_icon(category: str, key: str, kind: str) -> str:
    """The text that draws the icon of a node over its tile, written right after the tile."""
    size = TREE_ICON_SIZES[kind]
    left = TILE_CENTRE_X - size // 2  # from where the cell starts
    char = chr(START + 3 * _index(category, key))
    return space(left - CELL) + char + space(CELL - (left + size + 1))


def label_icon(category: str, key: str) -> str:
    """The icon in front of a name, and a space."""
    return chr(START + 3 * _index(category, key) + 1) + space(2)


def picker_cell(category: str, key: str, kind: str, look: str, width: int, tile_colour: str, icon_colour: str) -> list[dict]:
    """Text components (font weapons:icons) of a column `width` px wide (even) with the tile of
    a node in its middle and the icon over it; the pen ends at the end of the column."""
    size, icon = PICKER_SIZES[kind]
    centre = width // 2
    tile = chr(TILE_START + 8 * list(PICKER_SIZES).index(kind) + PICKER_LOOKS.index(look))
    after_tile = centre - size // 2 + size + 1
    return [
        {"text": space(centre - size // 2) + tile + space(centre - icon // 2 - after_tile), "font": F_ICONS, "color": tile_colour},
        {"text": chr(START + 3 * _index(category, key) + 2) + space(width - (centre + icon // 2 + 1)), "font": F_ICONS, "color": icon_colour},
    ]


def tile_cell(kind: str, look: str, width: int, tile_colour: str) -> list[dict]:
    """The same with no icon over the tile."""
    size, _ = PICKER_SIZES[kind]
    centre = width // 2
    tile = chr(TILE_START + 8 * list(PICKER_SIZES).index(kind) + PICKER_LOOKS.index(look))
    after_tile = centre - size // 2 + size + 1
    return [{"text": space(centre - size // 2) + tile + space(width - after_tile), "font": F_ICONS, "color": tile_colour}]


def _keep_width(image: Image.Image) -> Image.Image:
    # the game trims a glyph to its last column that is not fully transparent: a dot that cannot
    # be seen in the top right corner keeps the whole width
    if image.getpixel((image.width - 1, 0))[3] == 0:
        image.putpixel((image.width - 1, 0), (255, 255, 255, 1))
    return image


def _texture(category: str, key: str, size: int) -> Image.Image:
    source = Image.open(ICONS / category / f"{key}.png").convert("RGBA")
    return _keep_width(source.resize((size * OVERSAMPLE, size * OVERSAMPLE), Image.LANCZOS))


def write_icons(folder: Path):
    """The font weapons:icons and its textures in the resource pack at `folder`."""
    textures = Path(folder) / "assets/weapons/textures/font/icons"
    shutil.rmtree(textures, ignore_errors=True)
    textures.mkdir(parents=True)
    providers: list[dict] = [{"type": "space", "advances": {
        chr(SPACE_START + power.bit_length() * 2 + negative): -power if negative else power
        for power in (1, 2, 4, 8, 16, 32, 64) for negative in (0, 1)}}]
    for index, (category, key, kind) in enumerate(_keys()):
        tree_size = TREE_ICON_SIZES[kind]
        _texture(category, key, tree_size).save(textures / f"{category}_{key}_tree.png")
        providers.append({"type": "bitmap", "file": f"weapons:font/icons/{category}_{key}_tree.png", "height": tree_size,
                          "ascent": 7 - (TILE_CENTRE_Y - tree_size // 2), "chars": [chr(START + 3 * index)]})
        _texture(category, key, LABEL_ICON_SIZE).save(textures / f"{category}_{key}_label.png")
        providers.append({"type": "bitmap", "file": f"weapons:font/icons/{category}_{key}_label.png", "height": LABEL_ICON_SIZE,
                          "ascent": LABEL_ICON_SIZE - 1, "chars": [chr(START + 3 * index + 1)]})
        size, icon = PICKER_SIZES[kind]
        _texture(category, key, icon).save(textures / f"{category}_{key}_picker.png")
        # the tile's top is the line's top (ascent 7): the icon starts (size - icon) / 2 lower
        providers.append({"type": "bitmap", "file": f"weapons:font/icons/{category}_{key}_picker.png", "height": icon,
                          "ascent": 7 - (size - icon) // 2, "chars": [chr(START + 3 * index + 2)]})
    for kind_index, (kind, (size, _)) in enumerate(PICKER_SIZES.items()):
        for look_index, look in enumerate(PICKER_LOOKS):
            _keep_width(draw_tree_node(kind, look).convert("RGBA")).save(textures / f"tile_{kind}_{look}.png")
            providers.append({"type": "bitmap", "file": f"weapons:font/icons/tile_{kind}_{look}.png", "height": size,
                              "ascent": 7, "chars": [chr(TILE_START + 8 * kind_index + look_index)]})
    font = Path(folder) / "assets/weapons/font/icons.json"
    font.parent.mkdir(parents=True, exist_ok=True)
    font.write_text(json.dumps({"providers": providers}, indent=2, ensure_ascii=False), encoding="utf-8")
