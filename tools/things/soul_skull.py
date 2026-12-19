"""The skull of the Soul Rend ability: a screaming skull that flies at an enemy, trailing
soul fire behind it. Centred at (8, 8, 8), it faces -z; the flames reach back to z 26."""
from things.kit import carve, clear_fill, cube, flat_fill

# the hottest grey, for the heart of the soul fire
GLOW = {"C": ("ramp_core", "light")}

SKULL_FACE = carve(
    "ramp",
    north=[
        "SHHHHHHHS",
        "HHHHHHHHH",
        "HDDHHHDDH",
        "MDDMMMDDM",
        "MMMMDMMMM",
        "SMMDDDMMS",
        "SHDHDHDHS",
    ],
    side=[
        "SHHHHHHS",
        "HHHHHHHH",
        "HHHMMMMH",
        "MMMMMMMM",
        "SMMMMSMM",
        "SSMMMSSM",
        "SSSSSSSS",
    ],
    up=[
        "MHHHHHHHM",
        *["HHHHHHHHH"] * 6,
        "MHHHHHHHM",
    ],
    down=["DDDDDDDDD"] * 8,
    south=[
        "SSSSSSSSS",
        "SMMMMMMMS",
        "SMMMMMMMS",
        "SMMMMMMMS",
        "SMMMMMMMS",
        "SMMMMMMMS",
        "SSSSSSSSS",
    ],
    inlays=GLOW)

JAW = carve(
    "ramp",
    north=["HDHDHDH", "MMMMMMM", "SSSSSSS"],
    side=["MMMMMM", "MMMMMM", "SSSSSS"],
    up=["DDDDDDD"] * 6,
    inlays=GLOW)


def flame(name, frm, to, east_rows, up_rows, south_rows):
    """One ragged tongue of soul fire: a thin cube drawn only where it is carved."""
    return cube(name, frm, to, "ramp", fill=clear_fill, glow=15, shade=False,
                paint=carve("ramp", side=east_rows, up=up_rows, down=up_rows,
                            south=south_rows, inlays=GLOW))


MODELS = {
    "soul_skull": dict(
        tex=(64, 32), palette="shadow",
        frames=[
            {},  # jaw wide open
            {  # the jaw nearly shut and the flames shifted: the two alternate as it flies
                "jaw": dict(rot=(-5, 0, 0)),
                "flame_a": dict(move=(0, 0.6, 0.6)),
                "flame_b": dict(move=(0, -0.6, 0.7)),
                "flame_c": dict(move=(0, 0.6, 0.6)),
                "flame_d": dict(move=(0, -0.5, 0.8)),
            },
        ],
        cubes=[
            cube("cranium", (3.5, 6, 4), (12.5, 13, 12), "ramp", fill=flat_fill, paint=SKULL_FACE),
            # the jaw hangs open from a hinge at the back
            cube("jaw", (4.8, 2.8, 4.2), (11.2, 5.8, 9.8), "ramp", fill=flat_fill,
                 origin=[8, 5.8, 9.5], rot=(-26, 0, 0), paint=JAW),
            # the trail of soul fire, tongues getting smaller towards z 26
            flame("flame_a", (7.5, 4.5, 12), (8.5, 11.5, 18),
                  ["XXXXHX", "XXHXHH", "XHHMCC", "HHMMCC", "XHHMCC", "XXHXHH", "XXXXHX"],
                  ["X", "H", "X", "M", "H", "C"],
                  ["X", "X", "H", "M", "H", "X", "X"]),
            flame("flame_b", (7.25, 5.5, 17.5), (8.25, 10.5, 22),
                  ["XXXHX", "XHXHM", "HHMMC", "XHXHM", "XXXHX"],
                  ["X", "H", "M", "H", "M"],
                  ["X", "H", "M", "H", "X"]),
            flame("flame_c", (7.75, 6, 21.5), (8.75, 9.5, 24.5),
                  ["XXH", "XHM", "HMM", "XXH"],
                  ["X", "M", "H"],
                  ["X", "H", "M", "X"]),
            flame("flame_d", (7.5, 6.75, 24), (8.5, 8.75, 26),
                  ["XH", "HX"],
                  ["X", "H"],
                  ["H", "X"]),
            # cheekbones, a little proud of the face
            cube("cheek_w", (2.875, 7.4, 3.4), (4.875, 9.2, 6), "ramp", fill=flat_fill,
                 paint=carve("ramp", north=["HH", "MS"])),
            cube("cheek_e", (11.125, 7.4, 3.4), (13.125, 9.2, 6), "ramp", share="cheek_w", mirror=True),
            # the burning eyes, deep in their sockets
            cube("eye_e", (9.7, 9.3, 3.5), (11.1, 10.7, 4.3), "ramp_core",
                 fill=flat_fill, glow=15, shade=False),
            cube("eye_w", (4.9, 9.3, 3.5), (6.3, 10.7, 4.3), "ramp_core",
                 share="eye_e", mirror=True, glow=15, shade=False),
        ]),
}
