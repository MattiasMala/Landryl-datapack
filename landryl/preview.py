"""PNG preview of a tooltip or of a dialog text, drawn with the resource pack fonts.

Mimics how Minecraft draws text: glyphs at `y + 7 - ascent`, shadow offset by 1px with
color × 0.25. Tooltips: 10px lines (+2 after the name); the real tooltip_style background,
italic and bold are not drawn. Dialog texts: 9px lines, centred.
"""

import re
from typing import Any

from PIL import Image, ImageChops

from .font import FontMetrics, Glyph

__all__ = ["draw_tooltip", "draw_text", "grid"]

COLORS = {
    "black": "000000", "dark_blue": "0000AA", "dark_green": "00AA00", "dark_aqua": "00AAAA",
    "dark_red": "AA0000", "dark_purple": "AA00AA", "gold": "FFAA00", "gray": "AAAAAA",
    "dark_gray": "555555", "blue": "5555FF", "green": "55FF55", "aqua": "55FFFF",
    "red": "FF5555", "light_purple": "FF55FF", "yellow": "FFFF55", "white": "FFFFFF",
}
BACKGROUND = (40, 16, 24, 255)
DIALOG_BACKGROUND = (24, 24, 28, 255)
GUIDE = (90, 60, 70, 255)
MARGIN = 40  # room around the text box, for glyphs that stick out (emblem, negative offsets)
TEXT_MARGIN = 6


def _rgb(color: str) -> tuple[int, int, int]:
    hex_value = COLORS.get(color, color.lstrip("#"))
    return tuple(int(hex_value[i : i + 2], 16) for i in (0, 2, 4))  # type: ignore[return-value]


def _flatten(component: Any, style: dict[str, Any], text: dict[str, Any], out: list[tuple[str, dict[str, Any]]]):
    if isinstance(component, str):
        component = {"text": component}
    style = {**style, **{k: component[k] for k in ("color", "font") if k in component}}
    if "nbt" in component:
        # dynamic component: as in game, with interpret the value is itself a component
        name, index = re.fullmatch(r"text\.(\w+)(?:\[(\d+)\])?", component["nbt"]).groups()
        value = text[name] if index is None else text[name][int(index)]
        _flatten(value, style, text, out)
    elif component.get("text"):
        out.append((component["text"], style))
    for child in component.get("extra", []):
        _flatten(child, style, text, out)
    return out


def _line(fonts: FontMetrics, component: Any, color: str, text: dict[str, Any]) -> tuple[int, list[tuple[int, Glyph, tuple[int, int, int]]]]:
    x = 0
    glyphs = []
    for fragment, style in _flatten(component, {"color": color}, text, []):
        font = style.get("font", "minecraft:default")
        for char in fragment:
            glyph = fonts.glyph(font, char)
            if glyph.image is not None:
                glyphs.append((x, glyph, _rgb(style["color"])))
            x += glyph.advance
    return x, glyphs


def _tint(glyph: Glyph, color: tuple[int, int, int], scale: int, shadow: bool) -> Image.Image:
    w = round(glyph.image.width * glyph.scale * scale)
    h = round(glyph.image.height * glyph.scale * scale)
    image = glyph.image.resize((w, h), Image.NEAREST)
    alpha = image.getchannel("A").point(lambda a: 255 if a >= 128 else 0)
    if shadow:
        tinted = Image.new("RGBA", (w, h), tuple(c // 4 for c in color) + (255,))
    else:
        tinted = ImageChops.multiply(image, Image.new("RGBA", (w, h), color + (255,)))
    tinted.putalpha(alpha)
    return tinted


def draw_tooltip(fonts: FontMetrics, name: Any, lore: list[Any], text: dict[str, Any], scale: int = 2) -> Image.Image:
    """`text`: content of storage weapons:tmp text used to resolve dynamic components."""
    lines = [_line(fonts, name, "white", text)] + [_line(fonts, row, "dark_purple", text) for row in lore]
    width = max(w for w, _ in lines)
    height = len(lines) * 10 + 2
    canvas = Image.new("RGBA", ((width + 2 * MARGIN) * scale, (height + 2 * MARGIN) * scale), BACKGROUND)
    for y in range(height * scale):
        canvas.putpixel((MARGIN * scale - 1, MARGIN * scale + y), GUIDE)
        canvas.putpixel(((MARGIN + width) * scale, MARGIN * scale + y), GUIDE)
    for index, (_, glyphs) in enumerate(lines):
        base = MARGIN + index * 10 + (2 if index else 0)
        for shadow in (True, False):
            offset = 1 if shadow else 0
            for x, glyph, color in glyphs:
                image = _tint(glyph, color, scale, shadow)
                position = ((MARGIN + x + offset) * scale, (base + 7 - glyph.ascent + offset) * scale)
                canvas.alpha_composite(image, position)
    return canvas


def draw_text(fonts: FontMetrics, component: Any, scale: int = 2) -> Image.Image:
    """A dialog text with explicit line breaks and no shadow (the skill tree, landryl/tree.py)."""
    lines: list[list[tuple[Glyph, tuple[int, int, int]]]] = [[]]
    for fragment, style in _flatten(component, {"color": "white"}, {}, []):
        for char in fragment:
            if char == "\n":
                lines.append([])
            else:
                lines[-1].append((fonts.glyph(style.get("font", "minecraft:default"), char), _rgb(style["color"])))
    widths = [sum(glyph.advance for glyph, _ in line) for line in lines]
    canvas = Image.new("RGBA", ((max(widths) + 2 * TEXT_MARGIN) * scale, (len(lines) * 9 + 2 * TEXT_MARGIN) * scale), DIALOG_BACKGROUND)
    for index, line in enumerate(lines):
        x = TEXT_MARGIN + (max(widths) - widths[index]) // 2
        for glyph, color in line:
            if glyph.image is not None:
                canvas.alpha_composite(_tint(glyph, color, scale, False), (x * scale, (TEXT_MARGIN + index * 9 + 7 - glyph.ascent) * scale))
            x += glyph.advance
    return canvas


def grid(rows: list[list[Image.Image]]) -> Image.Image:
    """Images in rows, 10px apart, each cell as large as the largest image."""
    cell_w = max(image.width for row in rows for image in row)
    cell_h = max(image.height for row in rows for image in row)
    columns = max(len(row) for row in rows)
    canvas = Image.new("RGBA", (columns * (cell_w + 10) - 10, len(rows) * (cell_h + 10) - 10), (12, 6, 9, 255))
    for r, row in enumerate(rows):
        for c, image in enumerate(row):
            canvas.alpha_composite(image.convert("RGBA"), (c * (cell_w + 10), r * (cell_h + 10)))
    return canvas
