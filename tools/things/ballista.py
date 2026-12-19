"""The siege ballista an archer builds on the ground (it stands a while and shoots a bolt
at the nearest enemy; the game turns the whole model around the vertical to aim it). It
stands on y 0, centred on x 8, z 8, and shoots towards -z. A low frame on two rear wheels,
a centre post with an iron swivel, on the swivel the long grooved stock, at its front two
torsion arms in rope bundles with a sinew string, at its back a windlass with two handles.
Frames: 0 loaded (the string drawn back to the latch, the arms swept back, a bolt in the
groove), 1 just shot (the string straight between the arm tips, the arms sprung forward,
no bolt), 2 being wound (the string halfway back, the handles turned a quarter)."""
from things.kit import C, MATS, carve, cube, flat_fill, put, rect_fill

MATS.update({
    # the sinew rope of the torsion bundles, the string and the windlass
    "bal_rope": dict(light=C("dcbd7d"), base=C("b08c4a"), dark=C("7a5c2e"), deep=C("4e3a1c")),
})

IRONS = {"I": ("iron", "base"), "L": ("iron_lt", "base"), "P": ("bal_rope", "light"),
         "R": ("bal_rope", "base"), "p": ("bal_rope", "dark")}

# a wheel seen from its side: an iron-shod rim, wooden spokes, an iron hub
WHEEL = carve(
    "plank",
    side=[
        "XLLLLX",
        "LHMMHL",
        "LMIIML",
        "LMIIML",
        "LHMMHL",
        "XLLLLX",
    ],
    inlays=IRONS)

# a torsion bundle: the rope coiled in its wooden frame, iron feet on the sides
FRAME = carve(
    "plank_dark",
    north=[
        "HHHH",
        "MRpM",
        "MpRM",
        "SRpS",
    ],
    side=[
        "HHHH",
        "MMMM",
        "IMMI",
        "SMMS",
    ],
    up=[
        "HHHH",
        "HRRH",
        "HppH",
        "HHHH",
    ],
    inlays=IRONS)


def rail_paint(img, R, rng):
    """The groove down the top of the stock, iron bands near its ends, an iron muzzle."""
    plank = MATS["plank"]
    iron = MATS["iron"]
    x0, y0, w, h = R["up"]
    rect_fill(img, x0 + 1, y0, w - 2, h, plank["deep"])
    for row in (2, 3, h - 5, h - 4):
        rect_fill(img, x0, y0 + row, w, 1, iron["base"])
    for face in ("east", "west"):
        x0, y0, w, h = R[face]
        for col in (2, 3, w - 5, w - 4):
            rect_fill(img, x0 + col, y0, 1, h, iron["base"])
        rect_fill(img, x0, y0, w, 1, plank["light"])
    x0, y0, w, h = R["north"]
    rect_fill(img, x0, y0, w, h, iron["base"])
    rect_fill(img, x0, y0, w, 1, iron["light"])


def post_paint(img, R, rng):
    """Iron bands round the top and the foot of the post."""
    iron = MATS["iron"]
    for face in ("north", "east", "south", "west"):
        x0, y0, w, h = R[face]
        rect_fill(img, x0, y0 + 1, w, 1, iron["base"])
        rect_fill(img, x0, y0 + h - 2, w, 1, iron["dark"])


def swivel_paint(img, R, rng):
    """Four bright rivets on the swivel plate."""
    lt = MATS["iron_lt"]["base"]
    x0, y0, w, h = R["up"]
    for dx, dy in ((1, 1), (w - 2, 1), (1, h - 2), (w - 2, h - 2)):
        put(img, x0 + dx, y0 + dy, lt)


def arm_paint(img, R, rng):
    """An iron cap on the outer tip of the arm (mirrored for the east arm)."""
    lt = MATS["iron_lt"]
    x0, y0, w, h = R["north"]
    rect_fill(img, x0 + w - 2, y0, 2, h, lt["base"])
    x0, y0, w, h = R["south"]
    rect_fill(img, x0, y0, 2, h, lt["base"])
    x0, y0, w, h = R["up"]
    rect_fill(img, x0, y0, 2, h, lt["light"])
    x0, y0, w, h = R["down"]
    rect_fill(img, x0, y0, 2, h, lt["dark"])


def drum_paint(img, R, rng):
    """Iron rings at the ends of the drum, the rope wound round its middle."""
    iron = MATS["iron"]
    rope = MATS["bal_rope"]
    for face in ("north", "south", "up", "down"):
        x0, y0, w, h = R[face]
        for col in (0, 1, w - 2, w - 1):
            rect_fill(img, x0 + col, y0, 1, h, iron["base"])
        for col in (3, 4, 5):
            rect_fill(img, x0 + col, y0, 1, h, rope["dark"] if col == 4 else rope["base"])


def handle_paint(img, R, rng):
    """An iron grip at the top of each winch handle."""
    lt = MATS["iron_lt"]["base"]
    for face in ("north", "south", "east", "west"):
        x0, y0, w, h = R[face]
        rect_fill(img, x0, y0, w, 1, lt)


def ballista_cubes():
    return [
        # the stock: a grooved rail, its front slightly raised
        cube("rail", (6, 10.5, -7), (10, 13.5, 19), "plank", origin=[8, 12, 8], rot=(4, 0, 0),
             fill=flat_fill, paint=rail_paint),
        # the base frame and its rear wheels
        cube("skid_w", (1, 0, -2), (4, 2.5, 16), "plank_dark", fill=flat_fill),
        cube("skid_e", (12, 0, -2), (15, 2.5, 16), "plank_dark", share="skid_w", mirror=True),
        cube("cross_f", (4, 0.5, -2), (12, 2.5, 0.5), "plank_dark", fill=flat_fill),
        cube("cross_b", (4, 0.5, 10), (12, 2.5, 12.5), "plank_dark", share="cross_f"),
        cube("axle", (0, 2.25, 16.25), (16, 3.75, 17.75), "wood_dark", fill=flat_fill),
        cube("wheel_w", (-0.5, 0, 14), (1, 6, 20), "plank", fill=flat_fill, paint=WHEEL,
             face_mats={"up": "iron", "down": "iron", "north": "iron", "south": "iron"}),
        cube("wheel_e", (15, 0, 14), (16.5, 6, 20), "plank", share="wheel_w", mirror=True),
        cube("latch", (7, 13.1, 12), (9, 14.3, 13.5), "iron", fill=flat_fill),
        cube("handle_w", (2.4, 12, 16), (3.4, 16, 17), "plank_dark", origin=[2.9, 12, 16.5],
             fill=flat_fill, paint=handle_paint),
        # the centre post and the swivel the stock turns on
        cube("post", (6, 2.5, 4), (10, 9, 11), "plank_dark", fill=flat_fill, paint=post_paint),
        cube("swivel", (5, 9, 5), (11, 10.5, 11), "iron", fill=flat_fill, paint=swivel_paint),
        # the bow: torsion bundles flanking the muzzle, the arms through them
        cube("frame_w", (2, 10, -7), (6, 14, -3), "plank_dark", fill=flat_fill, paint=FRAME),
        cube("frame_e", (10, 10, -7), (14, 14, -3), "plank_dark", share="frame_w", mirror=True),
        cube("arm_w", (-6.5, 11, -6), (3, 13, -4.5), "plank", origin=[3, 12, -5.25],
             rot=(0, 25, 0), fill=flat_fill, paint=arm_paint),
        cube("arm_e", (13, 11, -6), (22.5, 13, -4.5), "plank", origin=[13, 12, -5.25],
             rot=(0, -25, 0), share="arm_w", mirror=True),
        # the string, one pair of cubes for each state
        cube("str_back_w", (-11.35, 11.75, 12.2), (8, 12.25, 12.8), "bal_rope",
             origin=[8, 12, 12.5], rot=(0, -45.2, 0), fill=flat_fill),
        cube("str_back_e", (8, 11.75, 12.2), (27.35, 12.25, 12.8), "bal_rope",
             origin=[8, 12, 12.5], rot=(0, 45.2, 0), share="str_back_w", mirror=True),
        cube("str_shot", (-6.46, 11.75, -4.72), (22.46, 12.25, -4.12), "bal_rope", fill=flat_fill),
        cube("str_half_w", (-7.72, 11.75, 3.7), (8, 12.25, 4.3), "bal_rope",
             origin=[8, 12, 4], rot=(0, -25.6, 0), fill=flat_fill),
        cube("str_half_e", (8, 11.75, 3.7), (23.72, 12.25, 4.3), "bal_rope",
             origin=[8, 12, 4], rot=(0, 25.6, 0), share="str_half_w", mirror=True),
        # the windlass at the back
        cube("drum", (3.5, 11, 15.5), (12.5, 13, 17.5), "wood_dark", fill=flat_fill,
             paint=drum_paint, face_mats={"east": "iron", "west": "iron"}),
        cube("handle_e", (12.6, 12, 16), (13.6, 16, 17), "plank_dark", origin=[13.1, 12, 16.5],
             share="handle_w"),
        # the loaded bolt, lying in the groove
        cube("bolt_shaft", (7.25, 13.4, -4), (8.75, 14.9, 11.5), "wood_dark",
             origin=[8, 12, 8], rot=(4, 0, 0), fill=flat_fill),
        cube("bolt_head", (7, 13.3, -7), (9, 15, -4), "iron_lt",
             origin=[8, 12, 8], rot=(4, 0, 0), fill=flat_fill),
        cube("bolt_fletch", (7.1, 13.2, 8.5), (8.9, 15.1, 11.5), "lamp",
             origin=[8, 12, 8], rot=(4, 0, 0), fill=flat_fill),
    ]


MODELS = {"ballista": dict(
    tex=(64, 128),
    cubes=ballista_cubes(),
    frames=[
        # loaded: the string at the latch, the bolt in the groove
        {"str_shot": {"hide": True}, "str_half_w": {"hide": True}, "str_half_e": {"hide": True}},
        # just shot: the arms sprung forward, the string straight, no bolt
        {"arm_w": {"rot": (0, 5, 0)}, "arm_e": {"rot": (0, -5, 0)},
         "str_back_w": {"hide": True}, "str_back_e": {"hide": True},
         "str_half_w": {"hide": True}, "str_half_e": {"hide": True},
         "bolt_shaft": {"hide": True}, "bolt_head": {"hide": True}, "bolt_fletch": {"hide": True}},
        # being wound: the string halfway back, the handles turned a quarter
        {"arm_w": {"rot": (0, 15, 0)}, "arm_e": {"rot": (0, -15, 0)},
         "str_back_w": {"hide": True}, "str_back_e": {"hide": True}, "str_shot": {"hide": True},
         "handle_w": {"rot": (90, 0, 0)}, "handle_e": {"rot": (90, 0, 0)},
         "bolt_shaft": {"hide": True}, "bolt_head": {"hide": True}, "bolt_fletch": {"hide": True}},
    ])}
