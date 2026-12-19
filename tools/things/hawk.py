"""The hunting hawk of an archer (Hawk Strike): it dives on an enemy, then circles over
it. A coloured model, centred at (8, 8, 8), flying towards -z: brown back and wings with
darker bars, a cream chest with flecks, a yellow hooked beak, yellow feet, dark eyes."""
from things.kit import MATS, C, carve, cube, flat_fill

MATS.update({
    "hawk_brown": dict(light=C("a97a4a"), base=C("8a5a33"), dark=C("5e3a1f"), deep=C("3a2412")),
    "hawk_cream": dict(light=C("fff6e3"), base=C("efe0bd"), dark=C("c0a071"), deep=C("8d7550")),
    "hawk_gold":  dict(light=C("ffd75e"), base=C("e8a825"), dark=C("b07414"), deep=C("6e4a0c")),
    "hawk_dark":  dict(light=C("2c2218"), base=C("141008"), dark=C("141008"), deep=C("141008")),
})

INK = {
    "W": ("hawk_cream", "light"), "B": ("hawk_cream", "base"), "b": ("hawk_cream", "dark"),
    "K": ("hawk_dark", "base"),
    "Y": ("hawk_gold", "base"), "y": ("hawk_gold", "dark"),
}

BODY = carve(
    "hawk_brown",
    north=["bBBBb", "BWBbB", "BBbBB", "bBWBB", "BbBBb"],
    side=["MMMMMMMMMMMM", "SMSMMMMMMMMM", "MSMSMMMMMMMB", "bMSMMMMBBBBB", "bbMMBBBBBBBB"],
    up=["SMMMS", "MSMSM", "MMMMM", "SMSMS", "MMMMM", "MMMMM", "SMSMS", "MMMMM", "MMMMM", "MSMSM", "HMMMH", "HHHHH"],
    down=["bBBBb", *["BBBBB"] * 10, "bBBBb"],
    south=["SMMMS", "MSSMM", "MMSMM", "SMMSM", "SSSSS"],
    inlays=INK)

HEAD = carve(
    "hawk_brown",
    north=["MMMM", "MBBM", "BBBB", "BBBB"],
    side=["MMMM", "MMKM", "MBBB", "MBBB"],
    up=["HHHH"] * 4,
    inlays=INK)

TAIL_FAN = carve(
    "hawk_brown",
    up=["MXMMXM", "MSMMSM", "MSMMSM", "SMSSMS", "XMSSMX", "XXMMXX"],
    down=["BXBBXB", "BbBBbB", "BbBBbB", "bBbbBb", "XBbbBX", "XXBBXX"],
    north=["XXMMXX"],
    south=["SXSSXS"],
    inlays=INK)

TAIL_CLOSED = carve(
    "hawk_brown",
    up=["MM", "MS", "MM", "SM", "MM", "SS"],
    down=["BB", "Bb", "BB", "bB", "BB", "bb"],
    inlays=INK)

# the inner part of the west wing; the east wing shares it, mirrored
WING_ARM = carve(
    "hawk_brown",
    up=["SSSSSS", "MSMSMS", "MMMMMM", "SMSMSM", "MMMMMM", "MMMMMM", "HHHHHH"],
    down=["bbbbbb", "BbBbBb", "BBBBBB", "bBbBbB", "BBBBBB", "BBBBBB", "WWWWWW"],
    north=["HHHHHH"],
    south=["SSSSSS"],
    inlays=INK)

# the outer part: the feather tips are cut into the texture
WING_HAND = carve(
    "hawk_brown",
    up=["MSSXXX", "MSSSXX", "MMSSSX", "MMSSSS", "MMMSSS", "HHHMMM"],
    down=["BbbXXX", "BbbbXX", "BBbbbX", "BBbbbb", "BBBbbb", "WWWBBB"],
    north=["HHHHHH"],
    south=["XXXSSS"],
    west=["MMMXXX"],
    inlays=INK)

WO_W = [5.5, 8.8, 7]
WO_E = [10.5, 8.8, 7]


def wings(west_rot, east_rot):
    return {name: dict(rot=rot, origin=origin)
            for name, rot, origin in (("wing_arm_w", west_rot, WO_W), ("wing_hand_w", west_rot, WO_W),
                                      ("wing_arm_e", east_rot, WO_E), ("wing_hand_e", east_rot, WO_E))}


DIVE_HEAD = dict(rot=(-35, 0, 0), origin=[8, 10.5, 1.5])

MODELS = {
    "hawk": dict(
        tex=(64, 32),
        frames=[
            # 0 wings up, 1 level, 2 down (0-1-2-1 is the beat); 3 the dive
            {**wings((0, 0, -30), (0, 0, 30)), "tail_closed": dict(hide=True)},
            {"tail_closed": dict(hide=True)},
            {**wings((0, 0, 25), (0, 0, -25)), "tail_closed": dict(hide=True)},
            {**wings((0, 55, 18), (0, -55, -18)),
             "head": DIVE_HEAD, "beak": DIVE_HEAD, "hook": DIVE_HEAD,
             "tail_fan": dict(hide=True)},
        ],
        cubes=[
            cube("body", (5.5, 5.5, 2), (10.5, 10.5, 14), "hawk_brown", fill=flat_fill, paint=BODY),
            cube("head", (6, 8.5, -2), (10, 12.5, 2), "hawk_brown", fill=flat_fill, paint=HEAD),
            cube("beak", (7.25, 9.25, -3.4), (8.75, 10.45, -1.9), "hawk_gold", fill=flat_fill,
                 paint=carve("hawk_gold", north=["HH", "MM"], up=["HH", "HH"])),
            cube("hook", (7.6, 8.55, -3.4), (8.4, 9.25, -2.6), "hawk_gold", fill=flat_fill,
                 paint=carve("hawk_gold", north=["D"], side=["D"])),
            cube("wing_arm_w", (0.5, 8.4, 3.5), (5.6, 9.2, 10.5), "hawk_brown",
                 fill=flat_fill, paint=WING_ARM),
            cube("wing_hand_w", (-4.5, 8.4, 4), (0.6, 9.2, 10), "hawk_brown",
                 fill=flat_fill, paint=WING_HAND),
            cube("wing_arm_e", (10.4, 8.4, 3.5), (15.5, 9.2, 10.5), "hawk_brown",
                 share="wing_arm_w", mirror=True),
            cube("wing_hand_e", (15.4, 8.4, 4), (20.5, 9.2, 10), "hawk_brown",
                 share="wing_hand_w", mirror=True),
            cube("foot_w", (6.5, 4.8, 9), (7.4, 5.6, 11.5), "hawk_gold", fill=flat_fill),
            cube("foot_e", (8.6, 4.8, 9), (9.5, 5.6, 11.5), "hawk_gold", share="foot_w", mirror=True),
            cube("tail_fan", (5, 7.3, 13.5), (11, 7.8, 19), "hawk_brown",
                 fill=flat_fill, paint=TAIL_FAN),
            cube("tail_closed", (7, 7.3, 13.5), (9, 7.8, 19.5), "hawk_brown",
                 fill=flat_fill, paint=TAIL_CLOSED),
        ]),
}
