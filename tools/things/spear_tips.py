"""The spear tips of Spearfield: the magic circle on the ground grows thorns of the same
green light (a ramp model, palette "nature", every cube glowing). Seven spikes of three
sizes stand on y 0 inside the footprint 2..14 and lean outwards, each a blade of stacked
cubes getting thinner to a point of the hottest grey, a bright vein down its faces, and a
broken ring of light on the ground around its base. Spikes of a size share their texture."""
from things.kit import carve, clear_fill, cube, flat_fill

# the letters of the carvings: C the hottest grey (the core of the palette)
GLOW = {"C": ("ramp_core", "base")}

# a blade face two pixels wide: the main tone and a bright vein, the top row all vein
def vein(rows):
    face = ["CC"] + ["MC"] * (rows - 2) + ["SC"]
    return carve("ramp", north=face, side=face, inlays=GLOW)


# the ring of light on the ground around a base: a diamond with a rune gap
RING = carve(
    "ramp",
    up=[
        "XCCX",
        "CXXC",
        "CXXC",
        "XCXX",
    ],
    inlays=GLOW)

# the parts of a spike, from the ground up: (width, height, material, paint)
PARTS = {
    "tall": ((2, 5, "ramp", vein(5)), (1.4, 4, "ramp", vein(4)), (0.9, 4, "ramp_core", None)),
    "mid": ((2, 5, "ramp", vein(5)), (1, 4.5, "ramp_core", None)),
    "short": ((1.4, 4, "ramp", vein(4)), (0.8, 2.5, "ramp_core", None)),
}

_SOURCES = {}


def spike(sfx, kind, cx, cz, rot):
    """A spike at (cx, cz), leaning as one piece around its base, with its ground ring."""
    made = []
    y = 0
    for i, (w, h, mat, paint) in enumerate(PARTS[kind]):
        key = (w, h, mat)
        src = _SOURCES.get(key)
        made.append(cube(f"{sfx}{i}", (cx - w / 2, y, cz - w / 2), (cx + w / 2, y + h, cz + w / 2), mat,
                         origin=[cx, 0, cz], rot=rot, share=src, paint=None if src else paint,
                         fill=None if src else flat_fill, glow=15))
        if src is None:
            _SOURCES[key] = f"{sfx}{i}"
        y += h
    src = _SOURCES.get("ring")
    made.append(cube(f"{sfx}_ring", (cx - 2, 0.05, cz - 2), (cx + 2, 0.05, cz + 2), "ramp",
                     faces=("up",), share=src, paint=None if src else RING,
                     fill=None if src else clear_fill, glow=15, shade=False))
    if src is None:
        _SOURCES["ring"] = f"{sfx}_ring"
    return made


def spear_cubes():
    return [
        *spike("a", "tall", 8, 8.4, (0, 0, 5)),
        *spike("b", "tall", 11.6, 4.8, (-8, 0, -14)),
        *spike("c", "mid", 4.4, 4.6, (-10, 0, 16)),
        *spike("d", "mid", 12, 11.8, (12, 0, -18)),
        *spike("e", "mid", 8.2, 4, (-18, 0, 0)),
        *spike("f", "short", 4.2, 10.6, (6, 0, 24)),
        *spike("g", "short", 7, 12.2, (20, 0, 5)),
    ]


MODELS = {"spear_tips": dict(tex=(32, 16), palette="nature", cubes=spear_cubes())}
