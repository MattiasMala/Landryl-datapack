"""The golden arrow of the archer's shots (Piercing Shot, Barrage, Snipe): a ramp model the
pack colours gold. It flies towards -z on the axis x 8, y 8: the point at z -2, the nock at
z 18. A thin shaft, a broad flat head with edges of the hottest grey, and two crossed
fletching planes whose barbs are cut out of the texture. Shown many times at once: 6 cubes,
every one glowing."""
from things.kit import carve, cube, flat_fill

# the letters of the carvings: C the hottest grey (the core of the palette)
GLOW = {"C": ("ramp_core", "base")}

# the head: a flat blade, its point ahead (the top row), a swallow tail behind
HEAD = carve(
    "ramp",
    up=[
        "XCX",
        "CMC",
        "CMC",
        "CCC",
        "CXC",
    ],
    down=[
        "CXC",
        "CCC",
        "CMC",
        "CMC",
        "XCX",
    ],
    inlays=GLOW)

# the same blade standing on its edge, seen from the side (the point is at the right)
HEAD_SIDE = carve(
    "ramp",
    side=[
        "CCCXX",
        "MMMMC",
        "CCCXX",
    ],
    inlays=GLOW)

# a vane seen from the side: tall at the nock (the left), tapering ahead, barbs cut apart
VANE_SIDE = carve(
    "ramp",
    side=[
        "CXMXX",
        "CMMMX",
        "MMMMM",
        "CMMMX",
        "CXMXX",
    ],
    inlays=GLOW)

# the same vane lying flat, seen from above (the front is the top row)
VANE_FLAT = carve(
    "ramp",
    up=[
        "XXMXX",
        "XMMMX",
        "MMMMM",
        "XMMMX",
        "CCMCC",
    ],
    down=[
        "CCMCC",
        "XMMMX",
        "MMMMM",
        "XMMMX",
        "XXMXX",
    ],
    inlays=GLOW)


def arrow_cubes():
    g = dict(glow=15, fill=flat_fill)
    return [
        cube("blade", (6.5, 8, -2), (9.5, 8, 3), "ramp", faces=("up", "down"), paint=HEAD, **g),
        cube("blade_v", (8, 6.5, -2), (8, 9.5, 3), "ramp", faces=("east", "west"), paint=HEAD_SIDE, **g),
        cube("spine", (7.7, 7.7, -2), (8.3, 8.3, 3), "ramp_core", **g),
        cube("shaft", (7.5, 7.5, 2), (8.5, 8.5, 18), "ramp", **g),
        cube("fletch_v", (8, 5.5, 13), (8, 10.5, 18), "ramp", faces=("east", "west"), paint=VANE_SIDE, **g),
        cube("fletch_h", (5.5, 8, 13), (10.5, 8, 18), "ramp", faces=("up", "down"), paint=VANE_FLAT, **g),
        cube("nock", (7.2, 7.2, 17), (8.8, 8.8, 18), "ramp_core", **g),
    ]


MODELS = {"arrow": dict(tex=(64, 32), palette="gold", cubes=arrow_cubes())}
