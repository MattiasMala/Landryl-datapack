"""The HUD of the abilities, bottom left, as in Destiny 2 (docs/spells): the super is a thick
line from the right corner of a diamond, filling in the colour of the style of the ultimate in
use; full, the diamond takes that colour too (the icon of the ultimate inside it). Under the
line the three abilities of the slots of the loadout (left click, Q, F): a square in the
colour of the ability's style, see-through while it cools down, its colour rising inside it.
Right of the squares, health over mana, two bars together as tall as a square, drawn as the
squares are: see-through and dark where empty (with a little of the bar's colour), the colour
of the bar from its left end as far as the health or the mana goes, one HUD pixel a step, and
a thin light frame over both. The colour is a little lighter at its top and darker at its
bottom, and a thin light line stands where it ends. A slot whose ability costs more mana than
the player has carries a thin edge in the mana's blue, its icon dim, whatever its cooldown
shows.
The HUD is shown to every player, whatever they hold and whatever their game mode.

A data pack cannot draw on the screen, so the HUD is the name of a boss bar of each player
(weapons:hud/<...>, module weapons:hud): one line of glyphs of the font weapons:hud. The bar of
a white boss bar is made transparent, and the text shaders of the game
(assets/minecraft/shaders/core/text.vsh and text.fsh, the game's own with the parts of SHADERS
added) draw the glyphs coloured with a HUD colour (red = green = blue + 1, as #FFFFFE) in the
bottom left corner instead of the top of the screen, as big on the screen as Destiny 2's HUD
whatever the GUI scale (SCREEN_SHARE, LEFT_SHARE, BOTTOM_SHARE: shares of the screen's height).

The HUD has a size of its own, so a texture is never a whole number of texels a screen pixel,
and the game takes for a pixel the one texel under its middle: left alone, the same frame is
one pixel thick on one side of a square and two on another, and the sides of the diamond come
out in uneven steps. Two rules make the sides of a shape alike. The vertex shader puts every
corner of a glyph on a whole screen pixel, at a size where SNAP HUD pixels are a whole number
of screen pixels: a square, the gap between two squares, the diamond and the thickness of the
super's line are multiples of SNAP, so each is as many screen pixels wherever it stands. The
fragment shader makes a pixel the mean of the part of the texture it covers. preview() draws
the same way.

Positions are in GUI pixels from the left end and the top of the line; a glyph `height` tall
with its top `top` below the top of the line has the ascent 7 - top (the game draws a bitmap
glyph from 7 - ascent below the top of the line). Every part of a line starts and ends at its
left end (`at`), and the line ends with a space of HUD_WIDTH, so the shader knows where the
game put it: centred on the screen, the top of the first boss bar 3 pixels from the top
(BossHealthOverlay: 12 - 9).
"""
from __future__ import annotations

import json
import math
import shutil
import zipfile
from pathlib import Path
from typing import Any, NamedTuple

from PIL import Image, ImageDraw

from landryl.abilities import MANA_UNIT

__all__ = ["HUD_FONT", "READY", "SUPER_STEPS", "FILL_STEPS", "HUD_WIDTH", "NO_ULTIMATE", "MANA_COLOUR", "LINE_X", "LINE_BITS", "FRAME_STARTS", "BAR_LEFT", "BAR_LENGTH", "BAR_BITS", "SHADERS", "HudAssets", "Glyph", "fill_level", "fill_parts", "super_level", "health_level", "mana_level", "slot_x", "screen_step", "screen_pixel", "screen_corner", "as_drawn", "CUT_ALPHA"]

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
# the look of a bar (the designer: no icons, and plain enough to go with the rest of the HUD):
# a bar is drawn as a square is, with BAR_SCALE texels a HUD pixel (2: its frame is then half a
# HUD pixel, as a square's)
BAR_SCALE = 2
# the red of health: a dark blood red, deeper than the Assassin #E0485C, the Berserker #E8503C
# and the oranges, so it reads as health and not as a style. The blue of mana, beside the
# colours of the styles (definitions/tree_*.bolt): deeper than the sky blue #4AA8F0, the pale
# blue #8CB8E8 and the teal #56D6C2; it is the edge of a square the player cannot pay too
# (module weapons:hud)
HEALTH_COLOUR = "#C01828"
MANA_COLOUR = "#2850E0"
BAR_COLOURS = {"health": HEALTH_COLOUR, "mana": MANA_COLOUR}
BAR_LIGHT = 0.12  # the top row of a bar's colour is this much lighter, the bottom row this much darker
BAR_TINT = 0.16  # the share of its colour in the dark of an empty bar: which bar is which is seen when both are empty
BAR_TIP_ALPHA = 150  # the light line where the colour ends
# the frame every part of the HUD carries (the designer): thin (half a HUD pixel) and light,
# around a ready square, a bar, the super's line and its full diamond
FRAME_ALPHA = 140
FRAME_PIECE = 256 // BAR_SCALE  # the HUD pixels of frame a texture can hold (256 texels at most)
FRAME_STARTS = list(range(0, SUPER_STEPS, FRAME_PIECE))  # where each piece of the frame of the super's line starts, from LINE_X
EMPTY_FRAME = 3.5  # texels across the white frame of the empty diamond
DIAMOND_FINE = 4  # the diamond is drawn this many times larger and brought down: a texel on a side holds the share of it the diamond covers
# what makes the sides of a shape alike on the screen (the top of this file)
SNAP = 3  # HUD pixels that are a whole number of screen pixels: the gap between two squares
TEXEL_REACH = 6  # texels a side of a screen pixel the fragment shader reads at most (a pixel covers more only on a screen under 320 pixels tall)
CUT_ALPHA = 26  # of 255: a pixel less opaque is left out (the game's text shader: under 0.1)
HOTBAR_HALF = 91  # GUI pixels: half the game's hotbar, which the HUD ends SNAP HUD pixels before


def _bits(span: int) -> list[int]:
    """The powers of two, largest first, that write any fill of 0 to `span` pixels as glyphs
    laid one after the other: a glyph a bit instead of a glyph a level."""
    return [1 << bit for bit in range(span.bit_length() - 1, -1, -1)]


LINE_BITS = _bits(SUPER_STEPS)
BAR_BITS = _bits(BAR_LENGTH)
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
    """The fill of the health bar, 0 to BAR_LENGTH pixels (as weapons:hud/bars works it out):
    a living player (`hp` at 1 or more) is never shown an empty bar."""
    if hp <= 0 or max_hp <= 0:
        return 0
    return min(BAR_LENGTH, max(1, hp * BAR_LENGTH // max_hp))


def mana_level(mana: int, mana_max: int) -> int:
    """The fill of the mana bar, 0 to BAR_LENGTH pixels (as weapons:hud/bars works it out;
    `mana` in MANA_UNITths of a point, `mana_max` in points)."""
    if mana <= 0 or mana_max <= 0:
        return 0
    return min(BAR_LENGTH, mana * BAR_LENGTH // mana_max // MANA_UNIT)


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


def screen_step(height: int, width: int = 0, scale: int = 1) -> int:
    """Screen pixels of SNAP HUD pixels on a screen `height` pixels tall, a whole number (the
    vertex shader's hudStep): the HUD is SCREEN_SHARE of the screen tall, to the nearest size
    that keeps SNAP HUD pixels whole. Given the screen's `width` and its GUI `scale`, never so
    big that the HUD reaches the game's hotbar (in the middle of the GUI's width, a whole
    number of GUI pixels rounded up): it ends SNAP HUD pixels before it."""
    step = int(height * SCREEN_SHARE * SNAP / HUD_HEIGHT + 0.5)
    if width:
        hotbar = (-(-width // scale) // 2 - HOTBAR_HALF) * scale
        step = min(step, (hotbar - int(height * LEFT_SHARE + 0.5)) * SNAP // (HUD_WIDTH + SNAP))
    return max(1, step)


def screen_pixel(place: int, step: int) -> int:
    """The screen pixel of a place in HUD pixels, from the HUD's corner (the vertex shader's
    hudPixel)."""
    return (2 * place * step + SNAP) // (2 * SNAP)


def screen_corner(height: int, step: int) -> tuple[int, int]:
    """The screen pixel of the HUD's top left corner on a screen `height` pixels tall, with
    `step` screen pixels for SNAP HUD pixels (the vertex shader's hudOrigin): LEFT_SHARE of
    the height from the left side, its bottom BOTTOM_SHARE of the height above the bottom."""
    tall = HUD_HEIGHT * step / SNAP
    return int(height * LEFT_SHARE + 0.5), int(height * (1 - BOTTOM_SHARE) - tall + 0.5)


def as_drawn(image: Image.Image, width: int, height: int, cut: bool = True) -> Image.Image:
    """A texture on `width` x `height` screen pixels as the fragment shader draws it: a pixel
    is the mean of the texels it covers, each weighing the area covered, and is left out
    under a tenth of opacity (the game's own text shader; `cut` False: kept). Repeating every
    texel as many times as there are pixels makes each pixel a mean of whole texels."""
    drawn = image.convert("RGBa")
    drawn = drawn.resize((image.width * width, image.height), Image.NEAREST).resize((width, image.height), Image.BOX)
    drawn = drawn.resize((width, image.height * height), Image.NEAREST).resize((width, height), Image.BOX).convert("RGBA")
    if cut:
        drawn.putalpha(drawn.getchannel("A").point(lambda value: 0 if value < CUT_ALPHA else value))
    return drawn


def _rgb(colour: str) -> tuple[int, int, int]:
    return (int(colour[1:3], 16), int(colour[3:5], 16), int(colour[5:7], 16))


def _lit(colour: str, share: float) -> tuple[int, int, int, int]:
    """`colour` with that share of white (above 0) or of black (below 0), opaque."""
    channels = _rgb(colour)
    if share >= 0:
        return (*(round(channel + (255 - channel) * share) for channel in channels), 255)
    return (*(round(channel * (1 + share)) for channel in channels), 255)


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
        """The line of the super, empty: see-through and dark, as the inside of a square
        that cools down."""
        image = Image.new("RGBA", (HUD_WIDTH - LINE_X, LINE_HEIGHT), SHADE)
        return self._glyph("line_track", image, LINE_X, LINE_Y, LINE_HEIGHT)

    def line_frames(self) -> list[Glyph]:
        """The frame of the super's line, over its colour and its empty part alike: thin and
        light, as a square's and a bar's. Its textures hold BAR_SCALE texels a HUD pixel, so
        the line, longer than a texture can be, is framed by pieces laid end to end
        (FRAME_STARTS). The last piece closes the right end; the left end has no edge: the
        line comes out from under the diamond's corner."""
        frames = []
        length = HUD_WIDTH - LINE_X
        for start in FRAME_STARTS:
            piece = min(FRAME_PIECE, length - start)
            image = Image.new("RGBA", (piece * BAR_SCALE, LINE_HEIGHT * BAR_SCALE), (0, 0, 0, 0))
            draw = ImageDraw.Draw(image)
            light = (255, 255, 255, FRAME_ALPHA)
            draw.line([(0, 0), (image.width - 1, 0)], fill=light)
            draw.line([(0, image.height - 1), (image.width - 1, image.height - 1)], fill=light)
            if start + piece == length:
                draw.line([(image.width - 1, 0), (image.width - 1, image.height - 1)], fill=light)
            frames.append(self._glyph(f"line_frame_{len(frames)}", image, LINE_X + start, LINE_Y, LINE_HEIGHT))
        return frames

    def line_bit(self, colour: str, width: int) -> Glyph:
        """A segment of the filled line, `width` a power of two (LINE_BITS), in a colour: the
        segments of the set bits of a level, one after the other, are the fill."""
        image = Image.new("RGBA", (width, LINE_HEIGHT), (*_rgb(colour), 255))
        return self._glyph(f"line_{colour[1:].lower()}_{width}", image, 0, LINE_Y, LINE_HEIGHT)

    # the bars (BAR_SCALE texels a HUD pixel): the top of each bar in the line
    BAR_TOP = {"health": SLOT_TOP, "mana": MANA_BAR_TOP}

    def bar_back(self, kind: str) -> Glyph:
        """A whole bar, empty: see-through and dark as the inside of a square that cools down,
        with a little of the bar's colour (BAR_TINT)."""
        dark = (*(round(shade + channel * BAR_TINT) for shade, channel in zip(SHADE, _rgb(BAR_COLOURS[kind]))), SHADE[3])
        image = Image.new("RGBA", (BAR_LENGTH * BAR_SCALE, BAR_HEIGHT * BAR_SCALE), dark)
        return self._glyph(f"{kind}_track", image, BAR_LEFT, self.BAR_TOP[kind], BAR_HEIGHT)

    def bar_bit(self, kind: str, width: int) -> Glyph:
        """A segment of a bar's colour, `width` a power of two (BAR_BITS), as tall as the bar: a
        little lighter at the top and darker at the bottom (BAR_LIGHT), the same in every
        column, so segments laid one after the other make any length."""
        rows = BAR_HEIGHT * BAR_SCALE
        image = Image.new("RGBA", (width * BAR_SCALE, rows), (0, 0, 0, 0))
        draw = ImageDraw.Draw(image)
        for y in range(rows):
            draw.line([(0, y), (image.width - 1, y)], fill=_lit(BAR_COLOURS[kind], BAR_LIGHT * (1 - 2 * y / (rows - 1))))
        return self._glyph(f"{kind}_{width}", image, 0, self.BAR_TOP[kind], BAR_HEIGHT)

    def bar_tip(self, kind: str) -> Glyph:
        """The thin light line where the colour of a bar ends: on the right half of its last
        HUD pixel, only when the bar is neither empty nor full."""
        image = Image.new("RGBA", (BAR_SCALE, BAR_HEIGHT * BAR_SCALE), (0, 0, 0, 0))
        ImageDraw.Draw(image).line([(BAR_SCALE - 1, 0), (BAR_SCALE - 1, image.height - 1)], fill=(255, 255, 255, BAR_TIP_ALPHA))
        return self._glyph(f"{kind}_tip", image, 0, self.BAR_TOP[kind], BAR_HEIGHT)

    def bar_frame(self, kind: str) -> Glyph:
        """The frame of a bar, over its colour and its empty part alike: thin and light, as
        the frame of a ready square."""
        image = Image.new("RGBA", (BAR_LENGTH * BAR_SCALE, BAR_HEIGHT * BAR_SCALE), (0, 0, 0, 0))
        ImageDraw.Draw(image).rectangle((0, 0, image.width - 1, image.height - 1), outline=(255, 255, 255, FRAME_ALPHA))
        return self._glyph(f"{kind}_frame", image, BAR_LEFT, self.BAR_TOP[kind], BAR_HEIGHT)

    def diamond(self, colour: str | None) -> Glyph:
        """The diamond: see-through with a white frame (None), or full of a colour with the
        thin light frame of a ready square."""
        size = SUPER_SIZE * OVERSAMPLE
        if colour is None:
            image = _diamond(size, [(0, (255, 255, 255, 200)), (EMPTY_FRAME, SHADE)])
        else:
            image = _diamond(size, [(0, (255, 255, 255, FRAME_ALPHA)), (OVERSAMPLE / 2, (*_rgb(colour), 255))])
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
            draw.rectangle((0, 0, size - 1, size - 1), fill=(*_rgb(colour), 255), outline=(255, 255, 255, FRAME_ALPHA), width=OVERSAMPLE // 2)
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

    def preview(self, lines: list[list[tuple[str, int]]], height: int = 1080, zoom: int = 2) -> Image.Image:
        """A sheet with HUD lines as the shaders draw them on a screen `height` pixels tall:
        each line a list of (glyph name, offset), on a sky and grass background. The corners
        of a glyph stand on whole screen pixels (screen_pixel) and a pixel is the mean of the
        texture it covers (as_drawn). The sheet is `zoom` times the screen, so a screen pixel
        can be told."""
        step = screen_step(height)
        files = {provider["chars"][0]: provider for provider in self.providers}
        margin = screen_pixel(PREVIEW_MARGIN, step)
        size = (screen_pixel(HUD_WIDTH, step) + 2 * margin, screen_pixel(HUD_HEIGHT, step) + 2 * margin)
        rows = []
        for parts in lines:
            row = Image.new("RGBA", size, (96, 118, 80, 255))
            ImageDraw.Draw(row).rectangle((0, 0, row.width - 1, row.height // 2), fill=(120, 150, 190, 255))
            for name, offset in parts:
                glyph = self.glyphs[name]
                provider = files[glyph.char]
                image = Image.open(self.folder / "assets/weapons/textures" / provider["file"].removeprefix("weapons:")).convert("RGBA")
                top = 7 - provider["ascent"]
                left, right = screen_pixel(glyph.x + offset, step), screen_pixel(glyph.x + offset + glyph.width, step)
                upper, lower = screen_pixel(top, step), screen_pixel(top + provider["height"], step)
                row.alpha_composite(as_drawn(image, right - left, lower - upper), (margin + left, margin + upper))
            rows.append(row)
        sheet = Image.new("RGBA", (rows[0].width, rows[0].height * len(rows)))
        for index, row in enumerate(rows):
            sheet.paste(row, (0, index * rows[0].height))
        return sheet.resize((sheet.width * zoom, sheet.height * zoom), Image.NEAREST)

    # ------------------------------------------------------------ files
    def write(self):
        """The font, the shaders and the boss bar."""
        font = {"providers": [{"type": "space", "advances": dict(sorted(self.space.items()))}, *self.providers]}
        self._write_json("assets/weapons/font/hud.json", font)
        with zipfile.ZipFile(self.jar) as jar:
            for name, parts in SHADERS.items():
                path = f"assets/minecraft/shaders/core/{name}"
                shader = jar.read(path).decode("utf-8")
                for anchor, part, after in parts:
                    if shader.count(anchor) != 1:
                        raise ValueError(f"the game's {name} changed: a part of the HUD has nowhere to go (landryl/hud.py)")
                    shader = shader.replace(anchor, anchor + part if after else part + anchor)
                target = self.folder / path
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_text(shader, encoding="utf-8")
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


# The parts added to the game's text shaders. The game hands the size of the screen in pixels
# to every text shader that names the block Globals (GlProgram.setupBindGroupLayouts binds it,
# GuiRenderer sets it on the pass), though its own text shaders do not read it.
VERTEX_HEAD = """#ifdef IS_GUI
// Landryl Weapons HUD (landryl/hud.py): the screen in pixels, and whether a glyph is one of
// the HUD (for the fragment shader)
#moj_import <minecraft:globals.glsl>
out float hudPart;
#endif

"""

VERTEX_PART = f"""#ifdef IS_GUI
    // Landryl Weapons HUD (landryl/hud.py): the glyphs of the name of a boss bar coloured with a
    // HUD colour (red = green = blue + 1) go from the top middle to the bottom left corner, at
    // a share of the screen's height, every corner of a glyph on a whole pixel of the screen
    hudPart = 0.0;
    ivec3 hudColour = ivec3(round(Color.rgb * 255.0));
    // the screen in GUI pixels, and this corner in GUI pixels from the top left
    vec2 hudGui = vec2(2.0 / ProjMat[0][0], -2.0 / ProjMat[1][1]);
    vec2 hudCorner = vec2(gl_Position.x / gl_Position.w + 1.0, 1.0 - gl_Position.y / gl_Position.w) * hudGui / 2.0;
    if (hudColour.r == hudColour.g && hudColour.b == hudColour.r - 1 && hudColour.r >= 32 && hudCorner.y < {LINE_TOP + HUD_HEIGHT + 8}.0) {{
        // the corner in HUD pixels from the left end and the top of the line, whole numbers
        // (the game centres the line on its own width of the screen, a whole number rounded up)
        vec2 hudLine = round(hudCorner - vec2(floor(ceil(hudGui.x - 0.01) / 2.0) - {HUD_WIDTH // 2}.0, {LINE_TOP}.0));
        // screen pixels of {SNAP} HUD pixels, a whole number (screen_step): the HUD a share of the
        // screen's height tall, but ending {SNAP} HUD pixels before the game's hotbar ({2 * HOTBAR_HALF}
        // GUI pixels in the middle of the GUI's width); then the corner in screen pixels
        float hudScale = round(ScreenSize.x / hudGui.x);
        float hudHotbar = (floor(ceil(hudGui.x - 0.01) / 2.0) - {HOTBAR_HALF}.0) * hudScale;
        float hudLeft = floor(ScreenSize.y * {LEFT_SHARE} + 0.5);
        float hudStep = max(1.0, min(floor(ScreenSize.y * {SCREEN_SHARE} * {SNAP}.0 / {HUD_HEIGHT}.0 + 0.5), floor((hudHotbar - hudLeft) * {SNAP}.0 / {HUD_WIDTH + SNAP}.0)));
        vec2 hudOrigin = vec2(hudLeft, floor(ScreenSize.y * (1.0 - {BOTTOM_SHARE}) - {HUD_HEIGHT}.0 * hudStep / {SNAP}.0 + 0.5));
        vec2 hudPixel = hudOrigin + floor((hudLine * hudStep + {SNAP / 2}) / {SNAP}.0);
        gl_Position.x = (hudPixel.x * 2.0 / ScreenSize.x - 1.0) * gl_Position.w;
        gl_Position.y = (1.0 - hudPixel.y * 2.0 / ScreenSize.y) * gl_Position.w;
        hudPart = 1.0;
    }}
#endif
"""

FRAGMENT_HEAD = f"""#ifdef IS_GUI
in float hudPart;

// Landryl Weapons HUD (landryl/hud.py): a pixel of a glyph of the HUD is the mean of the part
// of the glyph's texture it covers (`reach`: half a pixel, in texels), each texel weighing
// what the pixel covers of it. The game takes the one texel under the middle of a pixel: at
// the HUD's own size that draws the same edge one pixel thick on one side of a shape and two
// on another, and a slanted side in uneven steps. The vertex shader puts the corners of a
// glyph on whole pixels, so what a pixel covers lies inside its glyph.
vec4 hudTexel(vec2 reach) {{
    vec2 middle = texCoord0 * vec2(textureSize(Sampler0, 0));
    vec2 low = middle - reach;
    vec2 high = middle + reach;
    ivec2 first = ivec2(floor(low));
    ivec2 count = min(ivec2(ceil(high)) - first, ivec2({TEXEL_REACH}));
    vec4 sum = vec4(0.0);
    float area = 0.0;
    for (int row = 0; row < count.y; row++) {{
        for (int column = 0; column < count.x; column++) {{
            ivec2 texel = first + ivec2(column, row);
            vec2 part = max(min(high, vec2(texel) + 1.0) - max(low, vec2(texel)), 0.0);
            vec4 colour = texelFetch(Sampler0, texel, 0);
#ifdef IS_GRAYSCALE
            colour = colour.rrrr;
#endif
            sum += vec4(colour.rgb * colour.a, colour.a) * part.x * part.y;
            area += part.x * part.y;
        }}
    }}
    return sum.a > 0.0 ? vec4(sum.rgb / sum.a, sum.a / area) : vec4(0.0);
}}
#endif

"""

FRAGMENT_PART = """#ifdef IS_GUI
    // Landryl Weapons HUD: how much of its texture a pixel spans is worked out for every
    // glyph (a derivative has no meaning inside a branch), the mean only for a glyph of the HUD
    vec2 hudReach = abs(vec2(dFdx(texCoord0.x), dFdy(texCoord0.y))) * vec2(textureSize(Sampler0, 0)) / 2.0;
    if (hudPart > 0.5) {
        texColor = hudTexel(hudReach);
    }
#endif

"""

# each shader of the game the HUD adds to: (a line of the game's own found once, the part,
# whether the part goes after it or before it)
SHADERS = {
    "text.vsh": [("void main() {\n", VERTEX_HEAD, False), ("    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);\n", VERTEX_PART, True)],
    "text.fsh": [("void main() {\n", FRAGMENT_HEAD, False), ("#ifdef IS_SEE_THROUGH\n    vec4 color = texColor * vertexColor;\n", FRAGMENT_PART, False)],
}


def _diamond(size: int, layers: list[tuple[float, tuple[int, int, int, int]]]) -> Image.Image:
    """A diamond `size` texels across, a corner in the middle of each side of its square.
    `layers`: (how far inside the diamond's side it starts, in texels; its colour), each drawn
    over the last: a frame, then what it holds. Every row is laid by its distance to the
    middle, so the four sides mirror each other, which a polygon of the drawing library does
    not give."""
    big = size * DIAMOND_FINE
    image = Image.new("RGBA", (big, big), (0, 0, 0, 0))
    draw = ImageDraw.Draw(image)
    for inset, colour in layers:
        reach = big / 2 - inset * DIAMOND_FINE * math.sqrt(2)
        for y in range(big):
            count = int(reach - abs(y + 0.5 - big / 2) + 0.5)  # pixels of this row on each side of the middle
            if count > 0:
                draw.line([(big // 2 - count, y), (big // 2 + count - 1, y)], fill=colour)
    return image.resize((size, size), Image.BOX)


def _icon(category: str, key: str, size: int, alpha: int) -> Image.Image:
    """An icon of art/hud/icons (white on transparent) at `size` texture pixels, `alpha` of 255
    as opaque."""
    image = Image.open(ICONS / category / f"{key}.png").convert("RGBA").resize((size, size), Image.LANCZOS)
    if alpha < 255:
        image.putalpha(image.getchannel("A").point(lambda value: value * alpha // 255))
    return image
