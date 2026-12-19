"""The spear of light of Skewer (the ultimate of the Hasta Lancer): a ramp model the pack
colours with the nature palette. It flies towards -z, centred on (8, 8, 8): the tip at z -12,
the butt at z 28 (40 units long, two and a half blocks at size 1). A large leaf-shaped head
with a hot midrib, a bright collar where it meets the shaft, a long thin shaft and a glowing
butt. Frame 1 shows two flare planes around the head: its light flickers. Every cube glows;
shown 2 to 3 times its size it reads from far."""
from things.kit import carve, clear_fill, cube, flat_fill

# C is the hottest grey (the core of the palette)
GLOW = {"C": ("ramp_core", "base")}

# the leaf head lying flat, its point ahead (the top row), a hot midrib down its middle
LEAF_ROWS = [
    "XXXCCXXX",
    "XXCMMCXX",
    "XCMHHMCX",
    "CMMHHMMC",
    "CMMHHMMC",
    "CMMHHMMC",
    "CMMHHMMC",
    "XCMHHMCX",
    "XCMMMMCX",
    "XXCMMCXX",
    "XXXCCXXX",
    "XXXCCXXX",
    "XXXCCXXX",
    "XXXCCXXX",
]
LEAF_FLAT = carve("ramp", up=LEAF_ROWS, down=LEAF_ROWS, inlays=GLOW)

# the same leaf standing on its edge, seen from the side (the point is at the right)
LEAF_SIDE = carve(
    "ramp",
    side=[
        "XXXXXXCCCXXXXX",
        "XXXXXCCMMCCXXX",
        "XXXXCCMMMMMCCX",
        "CCCCMMHHHHMMMC",
        "XXXXCCMMMMMCCX",
        "XXXXXCCMMCCXXX",
        "XXXXXXCCCXXXXX",
        "XXXXXXXXXXXXXX",
    ],
    inlays=GLOW)

# a flare of rays around the head, cut out of the texture (frame 1 only)
FLARE_FLAT = carve(
    "ramp",
    up=[
        "XXXXCXXXX",
        "XCXXXXXCX",
        "XXXXXXXXX",
        "CXXXXXXXC",
        "XXXXXXXXX",
        "XCXXXXXCX",
        "XXXXCXXXX",
    ],
    down=[
        "XXXXCXXXX",
        "XCXXXXXCX",
        "XXXXXXXXX",
        "CXXXXXXXC",
        "XXXXXXXXX",
        "XCXXXXXCX",
        "XXXXCXXXX",
    ],
    inlays=GLOW)
FLARE_SIDE = carve(
    "ramp",
    side=[
        "XXCXCXX",
        "XXXXXXX",
        "XCXXXCX",
        "XXXXXXX",
        "CXXXXXC",
        "XXXXXXX",
        "XCXXXCX",
        "XXXXXXX",
        "XXCXCXX",
    ],
    inlays=GLOW)


def spear_cubes():
    g = dict(glow=15, fill=flat_fill)
    return [
        # the head: two crossed leaf planes and a hot spine between them
        cube("leaf_h", (4, 8, -12), (12, 8, 2), "ramp", faces=("up", "down"), paint=LEAF_FLAT, **g),
        cube("leaf_v", (8, 4, -12), (8, 12, 2), "ramp", faces=("east", "west"), paint=LEAF_SIDE, **g),
        cube("spine", (7.6, 7.6, -11), (8.4, 8.4, 1), "ramp_core", **g),
        # the collar, the long shaft and the glowing butt
        cube("collar", (7, 7, -0.5), (9, 9, 1.5), "ramp_core", **g),
        cube("shaft", (7.5, 7.5, 1), (8.5, 8.5, 27), "ramp", **g),
        cube("butt", (7.1, 7.1, 26.5), (8.9, 8.9, 28), "ramp_core", **g),
        # the flares of frame 1: rays of light around the head
        cube("flare_h", (3.5, 8, -12.5), (12.5, 8, -5.5), "ramp", faces=("up", "down"),
             fill=clear_fill, paint=FLARE_FLAT, glow=15),
        cube("flare_v", (8, 3.5, -12.5), (8, 12.5, -5.5), "ramp", faces=("east", "west"),
             fill=clear_fill, paint=FLARE_SIDE, glow=15),
    ]


MODELS = {
    "spear": dict(
        tex=(128, 64),
        palette="nature",
        frames=[
            {"flare_h": dict(hide=True), "flare_v": dict(hide=True)},
            {},
        ],
        cubes=spear_cubes()),
}
