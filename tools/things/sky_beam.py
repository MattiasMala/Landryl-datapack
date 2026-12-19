"""A pillar of light falling from the sky (Smite): the beacon-beam kind of the flat pillar
sprite (art/vfx/sprites/pillar_*.png), a hot core in a softer body.

A ramp model in the gold palette, every cube aglow and unshaded. It stands on y 0 around
(8, 8) and runs straight up to y 32; the game stretches it many times in height, so every
texture is vertical streaks only. Square columns one inside the other: a core of 3, a
see-through body of 6, a see-through shell of 10; the flash of frame 2 adds a wider shell
of 14. Each column has only its four side faces.

Frames: 0 the strike begins (the core alone, squeezed thin); 1 full (core, body, shell);
2 the flash (everything and the wide shell); 3 fading (a thin dashed core and a dashed
body); 4 last sparks (three short columns).
"""
from things.kit import CLEAR, cube, grey, rect_fill

# the greys of a ramp (landryl/palette.py TONES), by the letter of a streak pattern
BEAM_TONES = {"C": 255, "L": 214, "M": 170, "E": 108, "S": 56}


def beam_fill(pattern, alpha=255, dash=None):
    """Vertical streaks: one letter of `pattern` per pixel across a face, the same all the
    way down ('.' is a gap). `dash` = (on, off): rows of each column go clear in that rhythm,
    each column out of step with the next, so the light breaks into dashes."""
    def fill(img, rect, mat, face, rng):
        x0, y0, w, h = rect
        for xx in range(w):
            letter = pattern[xx % len(pattern)]
            if letter == ".":
                rect_fill(img, x0 + xx, y0, 1, h, CLEAR)
                continue
            colour = grey(BEAM_TONES[letter], alpha)
            for yy in range(h):
                on = dash is None or (yy + xx * 5) % (dash[0] + dash[1]) < dash[0]
                img.putpixel((x0 + xx, y0 + yy), colour if on else CLEAR)
    return fill


SIDES = ("north", "east", "south", "west")


def _col(name, frm, to, mat, fill, hide_in=()):
    return cube(name, frm, to, mat, fill=fill, faces=SIDES, glow=15, shade=False), hide_in


_CUBES = [
    # the standing beam
    _col("core", (6.5, 0, 6.5), (9.5, 32, 9.5), "ramp_core", beam_fill("LCL"), hide_in=(3, 4)),
    _col("body", (5, 0, 5), (11, 32, 11), "ramp", beam_fill("M.LL.M", alpha=170), hide_in=(0, 3, 4)),
    _col("shell", (3, 0, 3), (13, 32, 13), "ramp", beam_fill(".E.M..M.E.", alpha=90), hide_in=(0, 3, 4)),
    # the flash of frame 2
    _col("flash", (1, 0, 1), (15, 32, 15), "ramp", beam_fill(".L..C....C..L.", alpha=90), hide_in=(0, 1, 3, 4)),
    # the fading beam, broken into dashes
    _col("core_dash", (7.25, 0, 7.25), (8.75, 32, 8.75), "ramp_core", beam_fill("CL", dash=(5, 4)), hide_in=(0, 1, 2, 4)),
    _col("body_dash", (5.5, 0, 5.5), (10.5, 32, 10.5), "ramp", beam_fill("L..M.", alpha=170, dash=(4, 5)), hide_in=(0, 1, 2, 4)),
    # the last sparks
    _col("spark_a", (6.4, 0, 7.2), (7.4, 6, 8.2), "ramp_core", beam_fill("C"), hide_in=(0, 1, 2, 3)),
    _col("spark_b", (8.7, 4, 6.6), (9.5, 12, 7.4), "ramp_core", beam_fill("L"), hide_in=(0, 1, 2, 3)),
    _col("spark_c", (7.7, 9, 8.5), (8.5, 15, 9.3), "ramp_core", beam_fill("L"), hide_in=(0, 1, 2, 3)),
]

_FRAMES = []
for index in range(5):
    frame = {c["name"]: {"hide": True} for c, hide_in in _CUBES if index in hide_in}
    _FRAMES.append(frame)
# frame 0: the core alone, squeezed thin
_FRAMES[0]["core"] = {"frm": (7.4, 0, 7.4), "to": (8.6, 32, 8.6)}

MODELS = {
    "sky_beam": dict(
        tex=(128, 128),
        palette="gold",
        cubes=[c for c, _ in _CUBES],
        frames=_FRAMES),
}
