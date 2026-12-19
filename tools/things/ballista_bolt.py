"""The bolt the ballista shoots, seen flying: the same colours as the bolt loaded on the
ballista (dark wood, a heavy iron head, red vanes). It flies towards -z on the axis x 8,
y 8: the point at z -2, the back at z 16. Thicker than an arrow: a shaft 2 thick and four
red vanes made of two crossed planes."""
from things.kit import MATS, carve, cube, flat_fill, rect_fill

# a red vane seen from the side: tall at the back (the left), tapering ahead
VANE_SIDE = carve(
    "lamp",
    side=[
        "HMMXXX",
        "HMMMMX",
        "MMMMMM",
        "MMMMMM",
        "MMMMMM",
        "HMMMMX",
        "HMMXXX",
    ])

# the same pair of vanes lying flat, seen from above (the front is the top row)
VANE_FLAT = carve(
    "lamp",
    up=[
        "XXMMMXX",
        "XMMMMMX",
        "XMMMMMX",
        "MMMMMMM",
        "MMMMMMM",
        "HHMMMHH",
    ],
    down=[
        "HHMMMHH",
        "MMMMMMM",
        "MMMMMMM",
        "XMMMMMX",
        "XMMMMMX",
        "XXMMMXX",
    ])


def collar_paint(img, R, rng):
    """A dark iron collar where the shaft meets the head."""
    iron = MATS["iron"]["base"]
    x0, y0, w, h = R["east"]
    rect_fill(img, x0 + w - 2, y0, 2, h, iron)
    x0, y0, w, h = R["west"]
    rect_fill(img, x0, y0, 2, h, iron)
    x0, y0, w, h = R["up"]
    rect_fill(img, x0, y0, w, 2, iron)
    x0, y0, w, h = R["down"]
    rect_fill(img, x0, y0 + h - 2, w, 2, iron)


def bolt_cubes():
    return [
        cube("shaft", (7, 7, 2), (9, 9, 16), "wood_dark", fill=flat_fill, paint=collar_paint),
        cube("vane_v", (8, 4.5, 10), (8, 11.5, 16), "lamp", faces=("east", "west"), fill=flat_fill, paint=VANE_SIDE),
        cube("head", (6.5, 6.5, 0), (9.5, 9.5, 2), "iron_lt", fill=flat_fill),
        cube("tip", (7.25, 7.25, -2), (8.75, 8.75, 0), "iron_lt", fill=flat_fill),
        cube("butt", (7.1, 7.1, 15.3), (8.9, 8.9, 16), "iron", fill=flat_fill),
        cube("vane_h", (4.5, 8, 10), (11.5, 8, 16), "lamp", faces=("up", "down"), fill=flat_fill, paint=VANE_FLAT),
    ]


MODELS = {"ballista_bolt": dict(tex=(64, 32), cubes=bolt_cubes())}
