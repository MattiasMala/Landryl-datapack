"""The flame of the fire wall and of burning ground (model `fire`): a living flame of
nested tongues, about 14 wide at the base and 24 tall, standing on y 0 around x 8, z 8.
A ramp model in the fire palette; every cube glows and casts no shade of its own.

The outer body is a stack of boxes that narrow upwards, each twisted or leaning a little;
their tops are open and their sides are cut ragged (alpha 0) with vertical slits, wider
towards the top, so the white core inside licks through. A low ring of dim embers lies at
the base, and three loose wisps of flame drift beside and above the body. The four frames
flicker: the tongues lean the other way, the points rise or fall, the wisps jump."""
from things.kit import CLEAR, clear_fill, cube, grey, put, rect_fill

_CUTS = (0, 2, 5, 1, 3, 6, 2, 4, 1)


def _tongue_paint(seed, holes):
    """The four sides of a tongue of flame: a ragged licking top edge, a dark foot and dark
    corner rims, rising light streaks, and (when `holes`) slits of alpha 0 for the core."""
    def paint(img, R, rng):
        for f, face in enumerate(("north", "east", "south", "west")):
            x0, y0, w, h = R[face]
            cols = [[grey(170)] * h for _ in range(w)]
            for c in range(w):
                cut = _CUTS[(c * 7 + f * 5 + seed * 3) % 9] * h // 11
                edge = min(c, w - 1 - c)
                if edge == 0:
                    cut = max(cut, h // 2)
                elif edge == 1:
                    cut = max(cut, h // 4)
                for r in range(h):
                    if r < cut:
                        cols[c][r] = CLEAR
                    elif r == cut:
                        cols[c][r] = grey(214)
                    elif r == h - 1 or edge == 0:
                        cols[c][r] = grey(108)
                    elif (c * 2 + r * 3 + seed) % 11 == 0:
                        cols[c][r] = grey(214)
            if holes:
                for c in range(2, w - 2):
                    if (c * 3 + f * 2 + seed * 7) % 6:
                        continue
                    top = 0
                    while top < h and cols[c][top] == CLEAR:
                        top += 1
                    deep = h * 3 // 5
                    for r in range(top + 1, min(top + 1 + deep, h - 1)):
                        cols[c][r] = CLEAR
                        if r < top + 1 + deep // 2 and c + 1 < w - 1:
                            cols[c + 1][r] = CLEAR
            for c in range(w):
                for r in range(h):
                    put(img, x0 + c, y0 + r, cols[c][r])
    return paint


def _core_fill(img, rect, mat, face, rng):
    """The white heart of the flame, seen through the holes and from above."""
    x0, y0, w, h = rect
    rect_fill(img, x0, y0, w, h, grey(255))
    if face not in ("up", "down"):
        for c in range(w):
            if (c * 3) % 5 < 2:
                put(img, x0 + c, y0, grey(214))


def _wisp_fill(img, rect, mat, face, rng):
    """A loose little tongue: a bright middle, a ragged top, a dark foot."""
    x0, y0, w, h = rect
    for c in range(w):
        for r in range(h):
            if face == "up":
                col = grey(214)
            elif face == "down":
                col = grey(108)
            elif r == 0:
                col = CLEAR if (c + w) % 2 else grey(214)
            elif r == h - 1:
                col = grey(108)
            else:
                col = grey(214) if (c + r) % 3 == 0 else grey(170)
            put(img, x0 + c, y0 + r, col)


def _ember_fill(img, rect, mat, face, rng):
    x0, y0, w, h = rect
    rect_fill(img, x0, y0, w, h, grey(56 if face == "down" else 108))


def _ember_paint(img, R, rng):
    """The base ring: scattered embers around an open middle, its corners and outer edge
    broken up with alpha-0 gaps so it is not a hard square from above."""
    for face in ("up", "down"):
        x0, y0, w, h = R[face]
        for r in range(h):
            for c in range(w):
                d = min(c, r, w - 1 - c, h - 1 - r)
                corner = min(c, w - 1 - c) + min(r, h - 1 - r)
                if d >= 3 or corner < 2 or (corner < 4 and (c + r) % 2):
                    col = CLEAR
                elif face == "down":
                    continue
                elif d == 0 and (c + r) % 3 != 0:
                    col = CLEAR
                elif (c * 5 + r * 3) % 9 < 2:
                    col = CLEAR
                elif (c * 5 + r * 3) % 7 < 2:
                    col = grey(56)
                elif (c * 3 + r * 7) % 11 == 0:
                    col = grey(170)
                else:
                    col = grey(108)
                put(img, x0 + c, y0 + r, col)


def _cubes():
    fx = dict(glow=15, shade=False)
    return [
        cube("embers", (1, 0, 1), (15, 2, 15), "ramp_dim", fill=_ember_fill, paint=_ember_paint, **fx),
        cube("outer1", (2, 0, 2), (14, 10, 14), "ramp", origin=[8, 5, 8], rot=(0, 8, 0),
             fill=clear_fill, paint=_tongue_paint(0, True), **fx),
        cube("outer2", (3.5, 8, 3.5), (12.5, 17, 12.5), "ramp", origin=[8, 9, 8], rot=(0, 0, 5),
             fill=clear_fill, paint=_tongue_paint(1, True), **fx),
        cube("outer3", (5, 15, 5), (11, 22, 11), "ramp", origin=[8, 16, 8], rot=(0, 0, 9),
             fill=clear_fill, paint=_tongue_paint(2, True), **fx),
        cube("tip", (6.5, 20, 6.5), (9.5, 26, 9.5), "ramp", origin=[8, 21, 8], rot=(0, 0, 12),
             fill=clear_fill, paint=_tongue_paint(3, False), **fx),
        cube("tip2", (4.5, 20, 7), (6.5, 24, 9), "ramp", origin=[5.5, 20, 8], rot=(0, 0, 20),
             fill=_wisp_fill, **fx),
        cube("inner1", (5, 2, 5), (11, 13, 11), "ramp_core", fill=_core_fill, **fx),
        cube("inner2", (6.5, 11, 6.5), (9.5, 19, 9.5), "ramp_core", fill=_core_fill, **fx),
        cube("wisp1", (-1, 5, 7), (1, 9, 9), "ramp", fill=_wisp_fill, share="tip2", **fx),
        cube("wisp2", (14, 11, 6), (16, 14, 8), "ramp", fill=_wisp_fill, **fx),
        cube("wisp3", (6.5, 26, 7), (8.5, 29, 9), "ramp", fill=_wisp_fill, share="wisp2", **fx),
    ]


MODELS = {"fire": dict(tex=(128, 64), palette="fire", cubes=_cubes(), frames=[
    {},
    {"outer2": dict(rot=(0, 0, -6)), "outer3": dict(rot=(0, 0, -10)),
     "tip": dict(rot=(0, 0, -14), move=(0, -1, 0)), "tip2": dict(move=(5, 1, 0), rot=(0, 0, -25)),
     "inner2": dict(move=(0, -2, 0)), "wisp1": dict(move=(1, 6, 0)),
     "wisp2": dict(move=(-1, -5, 1)), "wisp3": dict(move=(-2, -2, 0))},
    {"outer1": dict(rot=(0, -10, 0)), "outer2": dict(rot=(0, 14, 0)), "outer3": dict(rot=(0, 0, 3)),
     "tip": dict(rot=(0, 0, 4), move=(0, 1.5, 0)), "tip2": dict(move=(1, 3, 0), rot=(0, 0, 10)),
     "inner2": dict(move=(0, 1, 0)), "wisp1": dict(move=(2, 10, 0)),
     "wisp2": dict(move=(-3, 3, -1)), "wisp3": dict(move=(1, -4, 0))},
    {"outer2": dict(rot=(0, 0, 8)), "outer3": dict(rot=(0, 0, 14)),
     "tip": dict(rot=(0, 0, 18), move=(-1, -2, 0)), "tip2": dict(move=(0, -1, 0), rot=(0, 0, 35)),
     "inner2": dict(move=(0, -1, 0)), "wisp1": dict(move=(0, 2, -1)),
     "wisp2": dict(move=(0, -8, 0)), "wisp3": dict(move=(2, 0, 1))},
])}
