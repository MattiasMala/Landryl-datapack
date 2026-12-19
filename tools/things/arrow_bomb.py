"""The Explosive Arrow: an arrow with a charge of black powder tied behind its head and a
burning fuse; it sticks into an enemy or a block and explodes later. It flies towards -z on
the axis x 8, y 8: the point at z -2, the nock at z 18. Two frames make the fuse burn:
frame 0 a small ember at its tip, frame 1 a bigger ember and a spark above it."""
from things.kit import MATS, carve, cube, flat_fill, put, rect_fill

# white vanes tipped with red at the nock end, the barbs cut out of the texture
RED = {"R": ("lamp", "base")}

VANE_SIDE = carve(
    "fletch",
    side=[
        "RXHXX",
        "RHMMX",
        "MMMMM",
        "RHMMX",
        "RXHXX",
    ],
    inlays=RED)

VANE_FLAT = carve(
    "fletch",
    up=[
        "XXMXX",
        "XMMMX",
        "HMMMH",
        "XHMHX",
        "RRMRR",
    ],
    down=[
        "RRMRR",
        "XHMHX",
        "HMMMH",
        "XMMMX",
        "XXMXX",
    ],
    inlays=RED)

# the powder charge: rope rings round it, a tied cross on its front and back
ROPE = {"R": ("wood_dark", "dark")}
BUNDLE = carve(
    "powder",
    north=[
        "..R.",
        "RRRR",
        "..R.",
        "..R.",
    ],
    side=[
        ".R.R.",
        ".R.R.",
        ".R.R.",
        ".R.R.",
    ],
    up=[
        "....",
        "RRRR",
        "....",
        "RRRR",
        "....",
    ],
    down=[
        "....",
        "RRRR",
        "....",
        "RRRR",
        "....",
    ],
    inlays=ROPE)


def head_paint(img, R, rng):
    """A bright edge where the head is ground sharp."""
    lt = MATS["iron_lt"]["light"]
    for face in ("east", "west"):
        x0, y0, w, h = R[face]
        rect_fill(img, x0, y0, w, 1, lt)
    x0, y0, w, h = R["north"]
    put(img, x0, y0, lt)
    put(img, x0 + w - 1, y0 + h - 1, lt)


def arrow_bomb_cubes():
    return [
        cube("shaft", (7.5, 7.5, 1), (8.5, 8.5, 18), "wood_dark", fill=flat_fill),
        cube("bundle", (6, 6, 1), (10, 10, 6), "powder", fill=flat_fill, paint=BUNDLE),
        cube("tip", (7.5, 7.5, -2), (8.5, 8.5, -0.5), "iron_lt", fill=flat_fill),
        cube("fuse", (7.6, 10, 3), (8.4, 13, 3.8), "fuse", fill=flat_fill),
        cube("fletch_v", (8, 5.5, 13), (8, 10.5, 18), "fletch", faces=("east", "west"), fill=flat_fill, paint=VANE_SIDE),
        cube("fletch_h", (5.5, 8, 13), (10.5, 8, 18), "fletch", faces=("up", "down"), fill=flat_fill, paint=VANE_FLAT),
        cube("head", (7, 7, -0.5), (9, 9, 1), "iron_lt", fill=flat_fill, paint=head_paint),
        cube("ember_big", (7.3, 12.5, 2.7), (8.7, 13.9, 4.1), "ember", fill=flat_fill, glow=15, shade=False),
        cube("ember", (7.6, 12.7, 3), (8.4, 13.5, 3.8), "ember", fill=flat_fill, glow=15, shade=False),
        cube("spark", (7.75, 14.6, 3.15), (8.25, 15.1, 3.65), "ember", fill=flat_fill, glow=15, shade=False),
        cube("nock", (7.2, 7.2, 17.2), (8.8, 8.8, 18), "wood_dark", fill=flat_fill),
    ]


MODELS = {"arrow_bomb": dict(
    tex=(64, 32),
    cubes=arrow_bomb_cubes(),
    frames=[
        {"ember_big": {"hide": True}, "spark": {"hide": True}},
        {"ember": {"hide": True}},
    ])}
