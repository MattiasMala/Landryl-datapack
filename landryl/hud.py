"""The HUD of the abilities, bottom left, as in Destiny 2 (docs/spells): the super is a thick
line from the right corner of a diamond, filling in the colour of the style of the ultimate in
use; full, the diamond takes that colour too (the icon of the ultimate inside it). Under the
line the three abilities of the slots of the loadout (left click, Q, F): a square in the
colour of the ability's style, see-through while it cools down, its colour rising inside it.
Right of the squares, health over mana, two bars together as tall as a square: each is a gem
in a setting of metal at its left end (red for health, blue for mana) and a frame of dark
metal with a gold trim around a well of dark glass; the liquid fills the well from its left
end, one HUD pixel a step, light at the top and dark at the bottom, a bright tip where it
ends, and the glass (a shadow under the upper trim, a shine, a mark at each quarter) lies
over liquid and empty well alike. A slot whose ability costs more mana than the player has
carries a thin edge in the mana's blue, its icon dim, whatever its cooldown shows.
The HUD is shown to every player, whatever they hold and whatever their game mode.

A data pack cannot draw on the screen, so the HUD is the name of a boss bar of each player
(weapons:hud/<...>, module weapons:hud): one line of glyphs of the font weapons:hud. The bar of
a white boss bar is made transparent, and the text shader of the game moves the glyphs coloured
with a HUD colour (red = green = blue + 1, as #FFFFFE) from the top of the screen to the bottom
left corner and scales them, so that the HUD is as big on the screen as Destiny 2's whatever
the GUI scale (SCREEN_SHARE, LEFT_SHARE, BOTTOM_SHARE: shares of the screen's height;
assets/minecraft/shaders/core/text.vsh, the game's own with SHADER_PART added).

Positions are in GUI pixels from the left end and the top of the line; a glyph `height` tall
with its top `top` below the top of the line has the ascent 7 - top (the game draws a bitmap
glyph from 7 - ascent below the top of the line). Every part of a line starts and ends at its
left end (`at`), and the line ends with a space of HUD_WIDTH, so the shader knows where the
game put it: centred on the screen, the top of the first boss bar 3 pixels from the top
(BossHealthOverlay: 12 - 9).
"""
from __future__ import annotations

import json
import shutil
import zipfile
from pathlib import Path
from typing import Any, NamedTuple

from PIL import Image, ImageDraw

from landryl.abilities import MANA_UNIT

__all__ = ["HUD_FONT", "READY", "SUPER_STEPS", "FILL_STEPS", "HUD_WIDTH", "NO_ULTIMATE", "MANA_COLOUR", "LINE_X", "LINE_BITS", "BAR_LEFT", "BAR_LENGTH", "BAR_BITS", "WELL_LEFT", "WELL_LENGTH", "HudAssets", "Glyph", "fill_level", "fill_parts", "super_level", "health_level", "mana_level", "slot_x"]

ICONS = Path(__file__).resolve().parents[1] / "art" / "hud" / "icons"
HUD_FONT = "weapons:hud"
READY = "#FFFFFE"  # the HUD colour: the shader moves these glyphs (their colours are in the textures)
NO_ULTIMATE = "#FFC440"  # the line without an ultimate in use
PREVIEW_MARGIN = 6  # around the HUD in previews/hud.png
# on the screen, as shares of its height, as in a 1151 x 644 capture of Destiny 2 (the HUD 62 px
# tall, 22 px from the left side, 59 px from the bottom)
SCREEN_SHARE = 0.096  # the HUD's height
LEFT_SHARE = 0.034
BOTTOM_SHARE = 0.092
LINE_TOP = 3  # where the game draws the name of the first boss bar
SUPER_SIZE = 30  # the diamond of the super, at the left end, its top the top of the line
ULTIMATE_SIZE = 18  # the icon of the ultimate, in the middle of the diamond
LINE_Y = 13  # the super's line: 3 px thick across the diamond's right corner
LINE_HEIGHT = 3
LINE_X = SUPER_SIZE - 2  # it starts under the corner
SLOT_SIZE = 18  # an ability, under the line
SLOT_ICON = 14
SLOT_GAP = 3
SLOT_LEFT = SUPER_SIZE + 2
SLOT_TOP = LINE_Y + LINE_HEIGHT + 2
HUD_HEIGHT = SLOT_TOP + SLOT_SIZE
FILL_STEPS = 9  # levels of the colour rising in an ability cooling down; FILL_STEPS: ready
# the bars of health and mana, right of the third square after a slot gap, health over mana,
# together exactly as tall as a square (the designer): from its top to its bottom
BAR_LEFT = SLOT_LEFT + 3 * (SLOT_SIZE + SLOT_GAP)
BAR_HEIGHT = 8
BAR_GAP = SLOT_SIZE - 2 * BAR_HEIGHT  # the 2 px between the two bars
MANA_BAR_TOP = SLOT_TOP + BAR_HEIGHT + BAR_GAP
# how long the bars are: the designer guessed "about twice the abilities" and asked to work it
# out; on his capture the panel right of the three squares is 99 px against their 74, 4/3, so
# the bars are 4/3 of the 60 px the three squares cover with their gaps (to tune: at twice the
# squares, 120, the HUD would reach past the game's hotbar at GUI scale 4 on 1920 x 1080)
BAR_LENGTH = (3 * SLOT_SIZE + 2 * SLOT_GAP) * 4 // 3
# the whole HUD ends on one vertical line: the bars and the super's line reach HUD_WIDTH (odd
# is fine: the game puts the name at width / 2 - HUD_WIDTH / 2 in whole numbers, the same
# floor the shader takes)
HUD_WIDTH = BAR_LEFT + BAR_LENGTH
SUPER_STEPS = HUD_WIDTH - LINE_X  # levels of the line (full included): one a pixel
# the look of a bar, ported from the chosen drawing: drawn with BAR_SCALE texels a HUD pixel
# (2: on a 1080p screen a HUD pixel is 2.9 screen pixels and the font atlas is sampled to the
# nearest texel, so every texel is seen; with more texels a HUD pixel rows would be dropped)
BAR_SCALE = 2
BAR_FRAME = 1  # HUD px of frame above, under and right of the well
BAR_GEM = 8  # HUD px the gem takes at the left end: the well starts after it
WELL_LEFT = BAR_GEM
WELL_LENGTH = BAR_LENGTH - BAR_FRAME - WELL_LEFT  # the liquid has WELL_LENGTH + 1 levels
WELL_HEIGHT = BAR_HEIGHT - 2 * BAR_FRAME
# the liquid, one colour a texel row from the top of the well to its bottom
LIQUID = {
    "health": ["#7A0E18", "#F0505C", "#E23444", "#C81E2E", "#C01828", "#B01624", "#A01420", "#90121C", "#7E1018", "#6C0E14", "#5A0C12", "#4A0A0E"],
    "mana": ["#142A86", "#6C98FF", "#4C78F4", "#3260EA", "#2850E0", "#244ACE", "#2042BC", "#1C3AA8", "#183294", "#142A80", "#10226C", "#0C1A58"],
}
WELL = {"health": ("#120607", "#221012"), "mana": ("#05070F", "#0E1226")}  # the empty glass, top and bottom
GEM = {"health": ("#FF8088", "#E02838", "#8E1220"), "mana": ("#9CBCFF", "#3C68F0", "#162E98")}  # light facet, stone, dark facet
TIP = {"health": "#FF9AA0", "mana": "#A8C4FF"}
OUTLINE = "#120E0A"
TRIM_LIGHT, TRIM, TRIM_DARK = "#E6CC8A", "#B8975A", "#6E5630"
# the blue of the edge of a square the player cannot pay (module weapons:hud), beside the
# colours of the styles (definitions/tree_*.bolt): the middle row of the mana liquid
MANA_COLOUR = "#2850E0"


def _bits(span: int) -> list[int]:
    """The powers of two, largest first, that write any fill of 0 to `span` pixels as glyphs
    laid one after the other: a glyph a bit instead of a glyph a level."""
    return [1 << bit for bit in range(span.bit_length() - 1, -1, -1)]


LINE_BITS = _bits(SUPER_STEPS)
BAR_BITS = _bits(WELL_LENGTH)
OVERSAMPLE = 4  # texture pixels for a GUI pixel: the shader draws the HUD larger than the GUI
SHADE = (20, 20, 20, 150)  # inside of what is not full


class Glyph(NamedTuple):
    char: str
    x: int  # GUI pixels from the left end of the line (of the slot, for the parts of a slot)
    width: int


def super_level(super_points: int, full: int) -> int:
    """The level of the line for a super, 0 to SUPER_STEPS pixels (as weapons:hud/line works
    it out)."""
    return min(SUPER_STEPS, super_points * SUPER_STEPS // full)


def fill_level(cooldown_left: int, cooldown: int) -> int:
    """How high the colour of an ability has risen, 0 to FILL_STEPS (ready)."""
    return FILL_STEPS - (cooldown_left * FILL_STEPS + cooldown - 1) // cooldown


def health_level(hp: int, max_hp: int) -> int:
    """The fill of the health bar, 0 to WELL_LENGTH pixels (as weapons:hud/bars works it out):
    a living player (`hp` at 1 or more) is never shown an empty well."""
    if hp <= 0 or max_hp <= 0:
        return 0
    return min(WELL_LENGTH, max(1, hp * WELL_LENGTH // max_hp))


def mana_level(mana: int, mana_max: int) -> int:
    """The fill of the mana bar, 0 to WELL_LENGTH pixels (as weapons:hud/bars works it out;
    `mana` in MANA_UNITths of a point, `mana_max` in points)."""
    if mana <= 0 or mana_max <= 0:
        return 0
    return min(WELL_LENGTH, mana * WELL_LENGTH // mana_max // MANA_UNIT)


def fill_parts(prefix: str, level: int, left: int, bits: list[int]) -> list[tuple[str, int]]:
    """The glyphs of a fill at a level, as (name, x in the line): the segment of each set bit
    of the level, each laid after the last, from `left`."""
    parts = []
    for bit in bits:
        if level >= bit:
            parts.append((f"{prefix}_{bit}", left))
            left += bit
            level -= bit
    return parts


def slot_x(slot: int) -> int:
    """Where a slot (0-2) starts."""
    return SLOT_LEFT + slot * (SLOT_SIZE + SLOT_GAP)


def _rgb(colour: str) -> tuple[int, int, int]:
    return (int(colour[1:3], 16), int(colour[3:5], 16), int(colour[5:7], 16))


def _rgba(colour: str, alpha: int = 255) -> tuple[int, int, int, int]:
    return (*_rgb(colour), alpha)


def _mix(a: str, b: str, t: float) -> tuple[int, int, int, int]:
    ca, cb = _rgb(a), _rgb(b)
    return tuple(round(ca[i] + (cb[i] - ca[i]) * t) for i in range(3)) + (255,)


# the player's hearts are not drawn: the health bar of the HUD shows the health. Set to False
# (one line) to draw them again: HudAssets.write() then stops writing the transparent sprites.
HIDE_HEARTS = True


class HudAssets:
    """The glyphs of the HUD (font weapons:hud), their textures, the text shader and the
    transparent white boss bar, written into the resource pack once per build."""

    FOLDERS = ("assets/weapons/textures/font/hud",)

    def __init__(self, folder: Path, jar: Path):
        self.folder = Path(folder)
        self.jar = Path(jar)
        self.providers: list[dict[str, Any]] = []
        self.next = 0xE000
        self.glyphs: dict[str, Glyph] = {}
        for name in self.FOLDERS:
            shutil.rmtree(self.folder / name, ignore_errors=True)
        self.space: dict[str, float] = {}

    # ------------------------------------------------------------ glyphs
    def _glyph(self, name: str, image: Image.Image, x: int, top: int, height: int) -> Glyph:
        """A bitmap glyph `height` GUI pixels tall whose top is `top` below the top of the line."""
        if name in self.glyphs:
            return self.glyphs[name]
        char = chr(self.next)
        self.next += 1
        # the game trims a glyph to its last column that is not fully transparent: a dot that
        # cannot be seen in the top right corner keeps the whole width
        image = image.copy()
        if image.getpixel((image.width - 1, 0))[3] == 0:
            image.putpixel((image.width - 1, 0), (255, 255, 255, 1))
        file = f"font/hud/{name}.png"
        target = self.folder / "assets/weapons/textures" / file
        target.parent.mkdir(parents=True, exist_ok=True)
        image.save(target)
        self.providers.append({"type": "bitmap", "file": f"weapons:{file}", "ascent": 7 - top, "height": height, "chars": [char]})
        glyph = Glyph(char, x, round(image.width * height / image.height))
        self.glyphs[name] = glyph
        return glyph

    # The game puts a glyph on a font atlas page of 256 x 256 pixels: a larger texture is not
    # drawn (a missing glyph instead, whose other width shifts the rest of the line). The line
    # is a plain colour, so its textures have one pixel per GUI pixel.
    def track(self) -> Glyph:
        """The line of the super, empty: a faint trace."""
        image = Image.new("RGBA", (HUD_WIDTH - LINE_X, LINE_HEIGHT), (255, 255, 255, 55))
        return self._glyph("line_track", image, LINE_X, LINE_Y, LINE_HEIGHT)

    def line_bit(self, colour: str, width: int) -> Glyph:
        """A segment of the filled line, `width` a power of two (LINE_BITS), in a colour: the
        segments of the set bits of a level, one after the other, are the fill."""
        image = Image.new("RGBA", (width, LINE_HEIGHT), (*_rgb(colour), 255))
        return self._glyph(f"line_{colour[1:].lower()}_{width}", image, 0, LINE_Y, LINE_HEIGHT)

    # the bars (BAR_SCALE texels a HUD pixel): the top of each bar in the line
    BAR_TOP = {"health": SLOT_TOP, "mana": MANA_BAR_TOP}

    def bar_back(self, kind: str) -> Glyph:
        """A whole bar, empty: a gem in a setting of metal at the left end (a diamond as tall
        as the bar, red for health, blue for mana: which bar is which is seen even when both
        are empty), then a frame of dark metal with a gold trim around a well of dark glass."""
        s = BAR_SCALE
        w, h = BAR_LENGTH * s, BAR_HEIGHT * s
        image = Image.new("RGBA", (w, h), (0, 0, 0, 0))
        draw = ImageDraw.Draw(image)
        x0 = (BAR_GEM // 2) * s  # the frame starts behind the middle of the gem
        well_top, well_bottom = WELL[kind]
        for y in range(h):
            draw.line([(x0, y), (w - 1, y)], fill=_mix(well_top, well_bottom, y / (h - 1)))
        # one texel of gold trim inside one texel of dark outline, the corners cut
        draw.rectangle((x0, 0, w - 1, h - 1), outline=_rgba(OUTLINE))
        draw.line([(x0 + 1, 1), (w - 2, 1)], fill=_rgba(TRIM_LIGHT))
        draw.line([(x0 + 1, 1), (x0 + 1, h - 2)], fill=_rgba(TRIM))
        draw.line([(x0 + 1, h - 2), (w - 2, h - 2)], fill=_rgba(TRIM_DARK))
        draw.line([(w - 2, 1), (w - 2, h - 2)], fill=_rgba(TRIM_DARK))
        for x, y in ((x0, 0), (w - 1, 0), (x0, h - 1), (w - 1, h - 1)):
            image.putpixel((x, y), (0, 0, 0, 0))
        for x, y in ((x0 + 1, 1), (w - 2, 1), (x0 + 1, h - 2), (w - 2, h - 2)):
            image.putpixel((x, y), _rgba(OUTLINE))
        # the gem: a diamond as tall as the bar, a setting of metal around a faceted stone
        size = BAR_GEM * s
        middle = (size - 1) / 2
        light, stone, dark = GEM[kind]
        draw.polygon([(middle, 0), (size - 1, middle), (middle, size - 1), (0, middle)], fill=_rgba(OUTLINE))
        draw.polygon([(middle, 1), (size - 2, middle), (middle, size - 2), (1, middle)], fill=_rgba(TRIM))
        draw.line([(middle, 1), (1, middle)], fill=_rgba(TRIM_LIGHT))
        draw.line([(middle, size - 2), (size - 2, middle)], fill=_rgba(TRIM_DARK))
        draw.polygon([(middle, 3), (size - 4, middle), (middle, size - 4), (3, middle)], fill=_rgba(stone))
        draw.polygon([(middle, 3), (middle, middle), (3, middle)], fill=_rgba(light))
        draw.polygon([(middle, size - 4), (middle, middle), (size - 4, middle)], fill=_rgba(dark))
        return self._glyph(f"{kind}_track", image, BAR_LEFT, self.BAR_TOP[kind], BAR_HEIGHT)

    def bar_bit(self, kind: str, width: int) -> Glyph:
        """A segment of a bar's liquid, `width` a power of two (BAR_BITS), as tall as the well:
        light at the top, dark at the bottom, the same in every column, so segments laid one
        after the other make any length."""
        s = BAR_SCALE
        rows = WELL_HEIGHT * s
        ramp = LIQUID[kind]
        image = Image.new("RGBA", (width * s, rows), (0, 0, 0, 0))
        draw = ImageDraw.Draw(image)
        for y in range(rows):
            draw.line([(0, y), (width * s - 1, y)], fill=_rgba(ramp[y * len(ramp) // rows]))
        return self._glyph(f"{kind}_{width}", image, 0, self.BAR_TOP[kind] + BAR_FRAME, WELL_HEIGHT)

    def bar_tip(self, kind: str) -> Glyph:
        """The bright edge where the liquid ends: one HUD pixel, over the last pixel of the
        liquid, only when the well is neither empty nor full."""
        s = BAR_SCALE
        image = Image.new("RGBA", (s, WELL_HEIGHT * s), (0, 0, 0, 0))
        ImageDraw.Draw(image).line([(s - 1, 1), (s - 1, WELL_HEIGHT * s - 2)], fill=_rgba(TIP[kind], 200))
        return self._glyph(f"{kind}_tip", image, 0, self.BAR_TOP[kind] + BAR_FRAME, WELL_HEIGHT)

    def bar_glass(self, kind: str) -> Glyph:
        """What lies over the well, liquid or not: the shadow under the upper trim, the shine
        of the glass, three marks at the quarters."""
        s = BAR_SCALE
        width, rows = WELL_LENGTH * s, WELL_HEIGHT * s
        image = Image.new("RGBA", (width, rows), (0, 0, 0, 0))
        draw = ImageDraw.Draw(image)
        for quarter in (1, 2, 3):
            x = width * quarter // 4
            draw.line([(x, 0), (x, rows - 1)], fill=(0, 0, 0, 80))
            draw.line([(x - 1, 0), (x - 1, rows - 1)], fill=(255, 255, 255, 26))
        draw.line([(1, 2), (width - 2, 2)], fill=(255, 255, 255, 30))  # the shine
        draw.line([(0, 0), (width - 1, 0)], fill=(0, 0, 0, 90))  # the shadow under the upper trim
        return self._glyph(f"{kind}_glass", image, BAR_LEFT + WELL_LEFT, self.BAR_TOP[kind] + BAR_FRAME, WELL_HEIGHT)

    def diamond(self, colour: str | None) -> Glyph:
        """The diamond: see-through with a white frame (None), or full of a colour."""
        size = SUPER_SIZE * OVERSAMPLE
        image = Image.new("RGBA", (size, size), (0, 0, 0, 0))
        middle = (size - 1) / 2
        corners = [(middle, 0), (size - 1, middle), (middle, size - 1), (0, middle)]
        if colour is None:
            ImageDraw.Draw(image).polygon(corners, fill=SHADE, outline=(255, 255, 255, 200), width=OVERSAMPLE)
        else:
            ImageDraw.Draw(image).polygon(corners, fill=(*_rgb(colour), 255))
        return self._glyph(f"diamond_{colour[1:].lower() if colour else 'empty'}", image, 0, 0, SUPER_SIZE)

    def ultimate(self, category: str, key: str, bright: bool) -> Glyph:
        icon = _icon(category, key, ULTIMATE_SIZE * OVERSAMPLE, 255 if bright else 210)
        middle = (SUPER_SIZE - ULTIMATE_SIZE) // 2
        return self._glyph(f"ultimate_{category}_{key}_{'bright' if bright else 'dim'}", icon, middle, middle, ULTIMATE_SIZE)

    def slot(self, colour: str, level: int) -> Glyph:
        """The square of an ability (x from where its slot starts): full of its colour when ready
        (FILL_STEPS), else see-through with the colour risen to `level`."""
        size = SLOT_SIZE * OVERSAMPLE
        image = Image.new("RGBA", (size, size), (0, 0, 0, 0))
        draw = ImageDraw.Draw(image)
        if level == FILL_STEPS:
            draw.rectangle((0, 0, size - 1, size - 1), fill=(*_rgb(colour), 255), outline=(255, 255, 255, 140), width=OVERSAMPLE // 2)
        else:
            draw.rectangle((0, 0, size - 1, size - 1), fill=SHADE)
            if level:
                draw.rectangle((0, size - round(size * level / FILL_STEPS), size - 1, size - 1), fill=(*_rgb(colour), 120))
            draw.rectangle((0, 0, size - 1, size - 1), outline=(255, 255, 255, 120), width=OVERSAMPLE // 2)
        return self._glyph(f"slot_{colour[1:].lower()}_{level}", image, 0, SLOT_TOP, SLOT_SIZE)

    def icon(self, category: str, key: str, bright: bool) -> Glyph:
        """The icon of an ability over its square (x from where its slot starts)."""
        icon = _icon(category, key, SLOT_ICON * OVERSAMPLE, 255 if bright else 170)
        inset = (SLOT_SIZE - SLOT_ICON) // 2
        return self._glyph(f"icon_{category}_{key}_{'bright' if bright else 'dim'}", icon, inset, SLOT_TOP + inset, SLOT_ICON)

    def short_slot(self, colour: str) -> Glyph:
        """The square of an ability off cooldown but costing more mana than the player has
        (x from where its slot starts): see-through with its colour risen to the top, so it
        looks neither ready (that square is opaque) nor cooling down (that colour still rises)."""
        size = SLOT_SIZE * OVERSAMPLE
        image = Image.new("RGBA", (size, size), (0, 0, 0, 0))
        draw = ImageDraw.Draw(image)
        draw.rectangle((0, 0, size - 1, size - 1), fill=SHADE)
        draw.rectangle((0, 0, size - 1, size - 1), fill=(*_rgb(colour), 120))
        draw.rectangle((0, 0, size - 1, size - 1), outline=(255, 255, 255, 120), width=OVERSAMPLE // 2)
        return self._glyph(f"slot_{colour[1:].lower()}_short", image, 0, SLOT_TOP, SLOT_SIZE)

    def mana_edge(self) -> Glyph:
        """A thin edge in the mana's blue, laid on the square of an ability that costs more mana
        than the player has (x from where its slot starts)."""
        size = SLOT_SIZE * OVERSAMPLE
        image = Image.new("RGBA", (size, size), (0, 0, 0, 0))
        ImageDraw.Draw(image).rectangle((0, 0, size - 1, size - 1), outline=(*_rgb(MANA_COLOUR), 255), width=OVERSAMPLE)
        return self._glyph("mana_edge", image, 0, SLOT_TOP, SLOT_SIZE)

    def empty_slot(self) -> Glyph:
        size = SLOT_SIZE * OVERSAMPLE
        image = Image.new("RGBA", (size, size), (0, 0, 0, 0))
        ImageDraw.Draw(image).rectangle((0, 0, size - 1, size - 1), fill=(255, 255, 255, 25), outline=(255, 255, 255, 70), width=OVERSAMPLE // 2)
        return self._glyph("slot_empty", image, 0, SLOT_TOP, SLOT_SIZE)

    # ------------------------------------------------------------ the line
    def spacing(self, advance: int) -> str:
        """Characters of the font that move the pen by `advance` GUI pixels (powers of two)."""
        text = ""
        sign = 1 if advance > 0 else -1
        left = abs(advance)
        power = 1 << 8
        while left:
            while power > left:
                power >>= 1
            char = chr(0xF000 + (power.bit_length() * 2) + (0 if sign > 0 else 1))
            self.space[char] = float(sign * power)
            text += char
            left -= power
        return text

    def at(self, glyph: Glyph, offset: int = 0) -> str:
        """The text that draws a glyph at its place (`offset` more px to the right: the slot of
        a part of a slot) from the left end of the line and brings the pen back there: parts can
        be left out of a line and the others stay where they are."""
        x = glyph.x + offset
        return self.spacing(x) + glyph.char + self.spacing(-(x + glyph.width + 1))

    def preview(self, lines: list[list[tuple[str, int]]], zoom: int = 3) -> Image.Image:
        """A sheet with HUD lines as the game draws them in the bottom left corner: each line a
        list of (glyph name, offset), on a sky and grass background, `zoom` times a GUI pixel."""
        files = {provider["chars"][0]: provider for provider in self.providers}
        rows = []
        for parts in lines:
            row = Image.new("RGBA", ((HUD_WIDTH + 2 * PREVIEW_MARGIN) * zoom, (HUD_HEIGHT + 2 * PREVIEW_MARGIN) * zoom), (96, 118, 80, 255))
            ImageDraw.Draw(row).rectangle((0, 0, row.width - 1, row.height // 2), fill=(120, 150, 190, 255))
            for name, offset in parts:
                glyph = self.glyphs[name]
                provider = files[glyph.char]
                image = Image.open(self.folder / "assets/weapons/textures" / provider["file"].removeprefix("weapons:")).convert("RGBA")
                top = 7 - provider["ascent"]
                row.alpha_composite(image.resize((glyph.width * zoom, provider["height"] * zoom), Image.NEAREST), ((PREVIEW_MARGIN + glyph.x + offset) * zoom, (PREVIEW_MARGIN + top) * zoom))
            rows.append(row)
        sheet = Image.new("RGBA", (rows[0].width, rows[0].height * len(rows)))
        for index, row in enumerate(rows):
            sheet.paste(row, (0, index * rows[0].height))
        return sheet

    # ------------------------------------------------------------ files
    def write(self):
        """The font, the shader and the boss bar."""
        font = {"providers": [{"type": "space", "advances": dict(sorted(self.space.items()))}, *self.providers]}
        self._write_json("assets/weapons/font/hud.json", font)
        with zipfile.ZipFile(self.jar) as jar:
            vanilla = jar.read("assets/minecraft/shaders/core/text.vsh").decode("utf-8")
        anchor = "    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);\n"
        if anchor not in vanilla:
            raise ValueError("the game's text.vsh changed: the HUD part has nowhere to go (landryl/hud.py)")
        shader = self.folder / "assets/minecraft/shaders/core/text.vsh"
        shader.parent.mkdir(parents=True, exist_ok=True)
        shader.write_text(vanilla.replace(anchor, anchor + SHADER_PART), encoding="utf-8")
        for sprite in ("white_background", "white_progress"):
            target = self.folder / f"assets/minecraft/textures/gui/sprites/boss_bar/{sprite}.png"
            target.parent.mkdir(parents=True, exist_ok=True)
            Image.new("RGBA", (182, 5), (0, 0, 0, 0)).save(target)
        if HIDE_HEARTS:
            self._hide_hearts()

    def _hide_hearts(self):
        """Every heart sprite of a player is written fully transparent, the size of the game's
        own sprite, at the sprite's own path: the health bar of the HUD is the health shown.
        The hearts of a mount (vehicle_*) stay drawn."""
        prefix = "assets/minecraft/textures/gui/sprites/hud/heart/"
        with zipfile.ZipFile(self.jar) as jar:
            for name in jar.namelist():
                if not name.startswith(prefix) or not name.endswith(".png"):
                    continue
                if name.rsplit("/", 1)[1].startswith("vehicle_"):
                    continue
                with jar.open(name) as sprite:
                    size = Image.open(sprite).size
                target = self.folder / name
                target.parent.mkdir(parents=True, exist_ok=True)
                Image.new("RGBA", size, (0, 0, 0, 0)).save(target)

    def _write_json(self, path: str, data: Any):
        file = self.folder / path
        file.parent.mkdir(parents=True, exist_ok=True)
        file.write_text(json.dumps(data, indent=2, ensure_ascii=False), encoding="utf-8")


SHADER_PART = f"""#ifdef IS_GUI
    // Landryl Weapons HUD (landryl/hud.py): the glyphs of the name of a boss bar coloured with a HUD
    // colour (red = green = blue + 1) go from the top middle to the bottom left corner, scaled
    // to a share of the screen's height
    ivec3 hudColour = ivec3(round(Color.rgb * 255.0));
    float hudScreenWidth = round(2.0 / ProjMat[0][0]);
    float hudScreenHeight = round(-2.0 / ProjMat[1][1]);
    float hudLineY = (1.0 - gl_Position.y / gl_Position.w) * hudScreenHeight / 2.0;
    if (hudColour.r == hudColour.g && hudColour.b == hudColour.r - 1 && hudColour.r >= 32 && hudLineY < {LINE_TOP + HUD_HEIGHT + 8}.0) {{
        float hudScale = hudScreenHeight * {SCREEN_SHARE} / {HUD_HEIGHT}.0;
        float hudLineX = (gl_Position.x / gl_Position.w + 1.0) * hudScreenWidth / 2.0 - (floor(hudScreenWidth / 2.0) - {HUD_WIDTH // 2}.0);
        float hudX = hudScreenHeight * {LEFT_SHARE} + hudLineX * hudScale;
        float hudY = hudScreenHeight * (1.0 - {BOTTOM_SHARE}) - {HUD_HEIGHT}.0 * hudScale + (hudLineY - {LINE_TOP}.0) * hudScale;
        gl_Position.x = (hudX * 2.0 / hudScreenWidth - 1.0) * gl_Position.w;
        gl_Position.y = (1.0 - hudY * 2.0 / hudScreenHeight) * gl_Position.w;
    }}
#endif
"""


def _icon(category: str, key: str, size: int, alpha: int) -> Image.Image:
    """An icon of art/hud/icons (white on transparent) at `size` texture pixels, `alpha` of 255
    as opaque."""
    image = Image.open(ICONS / category / f"{key}.png").convert("RGBA").resize((size, size), Image.LANCZOS)
    if alpha < 255:
        image.putalpha(image.getchannel("A").point(lambda value: value * alpha // 255))
    return image
