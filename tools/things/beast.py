"""A spectral beast of the Stampede ultimate: three charge side by side and trample
everything. A heavy horned beast between a bison and a boar, made of green light: a huge
humped shoulder, a lowered head with two forward horns, a short snout with tusks, four
short strong legs, a small tail that trails off like mist. It stands on y 0, centred on
x 8, and runs towards -z."""
from things.kit import carve, cube, flat_fill

# the hottest grey, for horns, tusks, eyes and hooves
GLOW = {"C": ("ramp_core", "light")}

# every part of the body that is not a leg: the gallop moves them together
BODY = ("hump", "head", "body", "rump", "snout", "tusk_w", "tusk_e", "horn_w", "horn_e", "tail")

LEGS = {
    "leg_fw": (5.25, 6, 1.75), "leg_fe": (10.75, 6, 1.75),
    "leg_hw": (5.25, 6, 13.25), "leg_he": (10.75, 6, 13.25),
}


def gait(front, hind, rise=0.0):
    """One beat of the gallop: the front and hind pairs swung about their hips
    (angle > 0: hooves forward), the whole body lifted by `rise`."""
    changes = {}
    if rise:
        changes.update({name: dict(move=(0, rise, 0)) for name in BODY})
    for name, origin in LEGS.items():
        angle = front if origin[2] < 8 else hind
        entry = dict(rot=(angle, 0, 0), origin=list(origin))
        if rise:
            entry["move"] = (0, rise, 0)
        changes[name] = entry
    return changes


HUMP = carve(
    "ramp",
    north=["HHHHHHHHHH"] * 2 + ["MHMHHHHMHM", "MMMMMMMMMM", "MMMMMMMMMM", "MMSMMMMSMM",
                                "MMMMMMMMMM", "SMMSMMSMMS", "SSMSMSMSSS"],
    side=["HHHHHHHH", "HHHHHHHH", "MHMHMHMH", "MMMMMMMM", "MMMMMMMM", "MSMMSMMM",
          "MMMMMMMM", "SMSMMSMS", "SSSMSMSS"],
    up=["HHHHHHHHHH"] * 8,
    inlays=GLOW)

HEAD = carve(
    "ramp",
    north=["MSMSMSM", "CSMMMSC", "MMMMMMM", "MMMMMMM", "SMMMMMS", "SSMMMSS"],
    side=["MMMMM", "MMMMC", "MMMMM", "SMMMM", "SMMMM", "SSMMM"],
    up=["HHHHHHH"] * 5,
    inlays=GLOW)

SNOUT = carve(
    "ramp",
    north=["MMMM", "MSSM", "SDDS", "SSSS"],
    up=["HHHH"] * 3,
    inlays=GLOW)

RUMP = carve(
    "ramp",
    south=["XSXMMXSX", "SMMSMMXX", "MMSMMSMX", "SMMMSMMS", "XSMSMMXX", "XXSMSXSX", "XSXXSXXX"],
    east=["XXSMMM", "XSMMMM", "SXMMMM", "XSSMMM", "SXMMMM", "XXSMMM", "XXXSSS"],
    west=["MMMSXX", "MMMMSX", "MMMMXS", "MMMSSX", "MMMMXS", "MMMSXX", "SSSXXX"],
    up=["XSXHHXSX", "SHHSHHSX", "HHHHHHHH", "HHHHHHHH", "HHHHHHHH", "HHHHHHHH"],
    inlays=GLOW)

# a near leg (the texture of the far pair is drawn again, dimmer); core-bright hooves
LEG = carve(
    "ramp",
    north=["MMM", "MMM", "MMM", "SMS", "MMM", "CCC", "CCC"],
    side=["MMM", "MMM", "SMM", "MMM", "SMS", "CCC", "CCC"],
    inlays=GLOW)

LEG_DIM = carve(
    "ramp_dim",
    north=["MMM", "MMM", "MMM", "SMS", "MMM", "CCC", "CCC"],
    side=["MMM", "MMM", "SMM", "MMM", "SMS", "CCC", "CCC"],
    inlays=GLOW)

TAIL = carve(
    "ramp",
    north=["MM", "MS", "SM"],
    south=["MM", "XS", "SX"],
    east=["MM", "SX", "XS"],
    west=["MM", "XS", "SX"],
    inlays=GLOW)

MODELS = {
    "beast": dict(
        tex=(64, 64), palette="nature",
        frames=[
            # a gallop: gathered, stretched high, landing, and coming back under
            gait(-30, 30),
            gait(42, -42, rise=1.2),
            gait(-10, 14),
            gait(-22, 24),
        ],
        cubes=[
            cube("hump", (3, 6, 0), (13, 15, 8), "ramp", fill=flat_fill, glow=15,
                 face_mats={"down": "ramp_dim"}, paint=HUMP),
            cube("head", (4.5, 4.5, -5), (11.5, 10.5, 0), "ramp", fill=flat_fill, glow=15,
                 face_mats={"down": "ramp_dim"}, paint=HEAD),
            cube("body", (3.5, 4.5, 7), (12.5, 12.5, 16), "ramp", fill=flat_fill, glow=15,
                 face_mats={"down": "ramp_dim"}),
            cube("rump", (4, 4.5, 14.5), (12, 11, 20), "ramp", fill=flat_fill, glow=15,
                 face_mats={"down": "ramp_dim"}, paint=RUMP),
            cube("snout", (6, 3, -7), (10, 6.5, -4.5), "ramp", fill=flat_fill, glow=15,
                 face_mats={"down": "ramp_dim"}, paint=SNOUT),
            cube("tusk_w", (4.9, 3.4, -6.7), (5.8, 6.1, -5.8), "ramp_core", fill=flat_fill,
                 glow=15, origin=[5.35, 3.6, -6.25], rot=(0, 0, 18)),
            cube("tusk_e", (10.2, 3.4, -6.7), (11.1, 6.1, -5.8), "ramp_core", share="tusk_w",
                 mirror=True, glow=15, origin=[10.65, 3.6, -6.25], rot=(0, 0, -18)),
            cube("horn_w", (4.3, 7.9, -6.9), (5.8, 9.4, -0.5), "ramp_core", fill=flat_fill,
                 glow=15, origin=[5.05, 8.65, -0.5], rot=(0, 16, 0)),
            cube("horn_e", (10.2, 7.9, -6.9), (11.7, 9.4, -0.5), "ramp_core", share="horn_w",
                 mirror=True, glow=15, origin=[10.95, 8.65, -0.5], rot=(0, -16, 0)),
            cube("leg_fw", (4, 0, 0.5), (6.5, 6.5, 3), "ramp", fill=flat_fill, glow=15, paint=LEG),
            cube("leg_hw", (4, 0, 12), (6.5, 6.5, 14.5), "ramp", share="leg_fw", glow=15),
            cube("leg_fe", (9.5, 0, 0.5), (12, 6.5, 3), "ramp_dim", fill=flat_fill, glow=15, paint=LEG_DIM),
            cube("leg_he", (9.5, 0, 12), (12, 6.5, 14.5), "ramp_dim", share="leg_fe", glow=15),
            cube("tail", (7.4, 8, 19.5), (8.6, 11, 20.7), "ramp", fill=flat_fill, glow=15, paint=TAIL),
        ]),
}
