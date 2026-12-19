"""A shade of the dead that fights for a reaper (the Army of the Dead ultimate raises up
to six). A floating spectre: a hooded skull with burning eyes, narrow shoulders, a ragged
cloak that tapers to torn strips, two thin arms ending in long claws. It floats centred on
x 8, z 8 and faces -z; its lowest strip hangs at about y 2, the hood tops out near y 23."""
import math

from things.kit import carve, cube, flat_fill

# the hottest grey, for what burns
GLOW = {"C": ("ramp_core", "light")}

# the cubes that lean as one body when the shade winds up and strikes
BODY = ("hood_top", "hood_w", "hood_e", "hood_b", "skull", "jaw", "shoulders", "torso",
        "strip_n", "strip_s", "strip_w", "strip_e", "eye_w", "eye_e")

SHOULDER_W = (4.4, 14, 7.7)
SHOULDER_E = (11.6, 14, 7.7)


def lean(angle):
    """The whole body turned about x through the centre (8, 8, 8)."""
    return {name: dict(rot=(angle, 0, 0), origin=[8, 8, 8]) for name in BODY}


def arms(swing, splay, body_angle=0):
    """Both arms swung about their shoulders (swing > 0: hands forward and down), the
    claws fanned apart by `splay` degrees; the shoulders follow a leaning body."""
    changes = {}
    rad = math.radians(body_angle)
    for side, shoulder in (("w", SHOULDER_W), ("e", SHOULDER_E)):
        x, y, z = shoulder
        origin = [x,
                  8 + math.cos(rad) * (y - 8) - math.sin(rad) * (z - 8),
                  8 + math.sin(rad) * (y - 8) + math.cos(rad) * (z - 8)]
        changes[f"arm_{side}"] = dict(rot=(body_angle + swing, 0, 0), origin=origin)
        for claw, spread in ((f"claw_{side}_a", -1), (f"claw_{side}_b", 0), (f"claw_{side}_c", 1)):
            changes[claw] = dict(rot=(body_angle + swing, 0, spread * splay), origin=origin)
    return changes


HOOD_TOP = carve(
    "ramp",
    north=["XHHHHHX", "HHHHHHH", "MDDDDDM"],
    side=["HHHHHHX", "MMMMMMM", "SMMMMMS"],
    up=["XHHHHHX", *["HHHHHHH"] * 5, "XHHHHHX"],
    down=["DDDDDDD"] * 7)

# the west side of the hood; the east side shares it, mirrored
HOOD_SIDE = carve(
    "ramp",
    north=["DH", "DH", "DM", "DM", "DM", "DM", "DS"],
    west=["HHHHHH", "HHHHHH", "HMMMMM", "HMMMMM", "MMMMMM", "MMMMMS", "XSSSSX"])

SKULL = carve(
    "ramp",
    north=["XHHHX", "HHHHH", "MDMDM", "MMMMM", "SMDMS"])

TORSO = carve(
    "ramp",
    north=["MHMMHM", "MHMMHM", "MMSMMM", "SMSMMS", "SMSSMS", "SSMSSS"],
    side=["MMMM", "MMMM", "MSMM", "SMMM", "SMMS", "SSSS"])

# the hem of the cloak: torn strips with holes, nothing below them
STRIP_FRONT = carve(
    "ramp",
    north=["MMMMMM", "MSMMSM", "SXMMXM", "SXSMXS", "XXSMXM", "XXSXXS"])

STRIP_SIDE = carve(
    "ramp",
    east=["MMM", "MSM", "MXS", "SXM", "XXS", "XXM"],
    west=["MMM", "MSM", "SXM", "MXS", "SXX", "MXX"])

MODELS = {
    "shade": dict(
        tex=(64, 32), palette="shadow",
        frames=[
            # 0 and 1 alternate as it hovers; 2 winds up; 3 is the strike
            arms(12, 13),
            {**arms(-4, 13),
             "strip_n": dict(move=(0, -0.4, 0)), "strip_s": dict(move=(0, 0.4, 0)),
             "strip_w": dict(move=(0, 0.4, 0)), "strip_e": dict(move=(0, -0.4, 0))},
            {**lean(12), **arms(-132, 8, 12)},
            {**lean(-16), **arms(71, 26, -16)},
        ],
        cubes=[
            # the hood: a cowl over the skull, open at the front
            cube("hood_top", (4.5, 21, 4.5), (11.5, 23.5, 11), "ramp", fill=flat_fill, paint=HOOD_TOP),
            cube("hood_w", (4.5, 14.5, 5.5), (6, 21, 11), "ramp", fill=flat_fill, paint=HOOD_SIDE),
            cube("hood_e", (10, 14.5, 5.5), (11.5, 21, 11), "ramp", share="hood_w", mirror=True),
            cube("hood_b", (6, 14.5, 9.5), (10, 21, 11), "ramp", fill=flat_fill),
            # the skull in its shadow, the eyes burning in front of it
            cube("skull", (5.5, 15.5, 6), (10.5, 20.5, 9.5), "ramp", fill=flat_fill, paint=SKULL),
            cube("eye_e", (8.5, 17.6, 5.4), (9.55, 18.7, 6.3), "ramp_core",
                 fill=flat_fill, glow=15, shade=False),
            cube("eye_w", (6.45, 17.6, 5.4), (7.5, 18.7, 6.3), "ramp_core",
                 share="eye_e", mirror=True, glow=15, shade=False),
            cube("jaw", (6.4, 14.3, 5.8), (9.6, 15.5, 8.8), "ramp", fill=flat_fill,
                 paint=carve("ramp", north=["DHDH", "SSSS"])),
            # narrow shoulders, the cloak tapering under them
            cube("shoulders", (4.5, 12.8, 6.5), (11.5, 15, 10), "ramp", fill=flat_fill,
                 paint=carve("ramp", north=["MHHHHHM", "MMMMMMM", "SSMMMSS"])),
            cube("torso", (5, 7.5, 6.6), (11, 13, 9.9), "ramp", fill=flat_fill, paint=TORSO),
            # torn strips instead of legs
            cube("strip_n", (5.2, 2, 6.7), (10.8, 7.6, 6.7), "ramp", fill=flat_fill,
                 faces=("north", "south"), paint=STRIP_FRONT),
            cube("strip_s", (5.2, 2, 9.7), (10.8, 7.6, 9.7), "ramp",
                 faces=("north", "south"), share="strip_n"),
            cube("strip_w", (5.5, 2, 6.75), (5.5, 7.6, 9.75), "ramp", fill=flat_fill,
                 faces=("east", "west"), paint=STRIP_SIDE),
            cube("strip_e", (10.5, 2, 6.75), (10.5, 7.6, 9.75), "ramp",
                 faces=("east", "west"), share="strip_w", mirror=True),
            # thin arms with long claws; the frames pose them
            cube("arm_w", (3.875, 8.2, 7.2), (4.875, 14.2, 8.2), "ramp", fill=flat_fill,
                 paint=carve("ramp", north=["M", "M", "S", "M", "M", "S"])),
            cube("arm_e", (11.125, 8.2, 7.2), (12.125, 14.2, 8.2), "ramp", share="arm_w", mirror=True),
            cube("claw_w_a", (3.95, 5.2, 7.45), (4.65, 8.5, 8.15), "ramp", fill=flat_fill,
                 paint=carve("ramp", north=["M", "M", "H", "H"], side=["M", "M", "H", "H"])),
            cube("claw_w_b", (3.95, 5.2, 7.45), (4.65, 8.5, 8.15), "ramp", share="claw_w_a"),
            cube("claw_w_c", (3.95, 5.2, 7.45), (4.65, 8.5, 8.15), "ramp", share="claw_w_a"),
            cube("claw_e_a", (11.35, 5.2, 7.45), (12.05, 8.5, 8.15), "ramp", share="claw_w_a", mirror=True),
            cube("claw_e_b", (11.35, 5.2, 7.45), (12.05, 8.5, 8.15), "ramp", share="claw_w_a", mirror=True),
            cube("claw_e_c", (11.35, 5.2, 7.45), (12.05, 8.5, 8.15), "ramp", share="claw_w_a", mirror=True),
        ]),
}
