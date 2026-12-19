"""Builds the 3D models of the pack (art/models): the "things" the abilities leave or throw.

  uv run --project C:/Users/User/Documents/mcbeet-projects/beet python tools/build_thing_textures.py [name ...]

builds the models named (all of them without a name). What a model is made of, the files it
writes and how to write a new one: tools/things/kit.py. The first models are here (totem,
trap, mine, meteor); the others each have a file in tools/things/.

The four of this file keep the model.json Blockbench exported for them (`export=False`): this
script only paints their texture and writes their operations for Blockbench. To export one
again (the bbmodel MCP workspace root is C:/Users/User/Documents/BlockbenchModels):
    mcp__bbmodel_create  WS/landryl_things/<n>.bbmodel --format java_block --name <n> \
        --resolution.width W --resolution.height H --no-box-uv --overwrite
    mcp__bbmodel_edit    WS/landryl_things/<n>.bbmodel @art/models/_ops/<n>.json
    mcp__bbmodel_validate WS/landryl_things/<n>.bbmodel
    mcp__bbmodel_export_java_block WS/landryl_things/<n>.bbmodel --output landryl_things/<n>.model.json \
        --version 1.21.6 --no-export-pivots --overwrite
    copy .bbmodel -> art/models/<n>.bbmodel
    WS/landryl_things/<n>.model.json -> art/models/<n>/model.json, its "textures" set to
        {"0": "weapons:thing/<n>", "particle": "weapons:thing/<n>"}, written with indent 1

A model is noise on its materials (fill_face) unless a cube names another fill. The totem is
drawn instead: grain_fill, stone_fill and flat_fill, and carve(), which writes each face out
in letters (INLAYS, OWN).
"""
import sys

from things.kit import CLEAR, MATS, build, carve, cube, flat_fill, grain_fill, put, rect_fill, stone_fill


# The totem: three heads carved one on the other, each looking ahead and behind (who plants it
# sees its back). From the ground: the bear, in walnut, with its teeth; the warrior, in oak,
# with its tusks and its painted brow; the thunderbird, in walnut, with its beak, its wings
# spread and its horns. Gold rings between them, a stone foot with runes that glow.
TOTEM_BEAR = carve(
    "t_walnut",
    north=[
        "..........",
        "..........",
        "DgGD..DGgD",
        "DGkD..DkGD",
        ".O......O.",
        ".Q......Q.",
        "..........",
        "..........",
        "..........",
    ],
    side=[
        "..........",
        "..........",
        "..........",
        "..........",
        "..........",
        "T.T.T.T.T.",
        ".T.T.T.T.T",
        "..........",
        "..........",
    ])
TOTEM_WARRIOR = carve(
    "t_oak",
    north=[
        "........",
        "........",
        "DGg..gGD",
        "DkG..GkD",
        ".T....T.",
        "..T..T..",
        ".DDDDDD.",
    ],
    side=[
        "........",
        "...OO...",
        "..OggO..",
        "..OggO..",
        "...OO...",
        "........",
        "........",
    ])
TOTEM_BIRD = carve(
    "t_walnut",
    north=[
        "DDD..DDD",
        "DgGDDGgD",
        "..kDDk..",
        "O......O",
        "QO....OQ",
        ".Q....Q.",
    ],
    up=[
        "........",
        ".OOOOOO.",
        ".O....O.",
        ".O.TT.O.",
        ".O.TT.O.",
        ".O....O.",
        ".OOOOOO.",
        "........",
    ])
# a wing, from the head out: its arm with gold studs, then the feathers, longer towards the tip
TOTEM_WING = carve(
    "t_walnut",
    north=[
        "SSSSSSSD",
        "YSYSYSYS",
        "OTOTOTOT",
        "OTOTOTOT",
        "XXoTOTOT",
        "XXXXotQU",
    ],
    up=["MMMMMMMM", "MMMMMMMM"],
    down=["XXXXXXXX", "XXXXXXXX"])
TOTEM_RUNES = carve("t_stone", north=[".G.GG...G.", ".G..G.G.G."], side=[".G.GG...G.", ".G..G.G.G."])
TOTEM_FOOT = carve("t_stone", north=["............", "..D.....D..."], side=["............", "...D.....D.."])


def totem_cubes():
    def both(name, frm, to, mat, **more):
        """A part of a face and the same on the back of the head."""
        (x0, y0, z0), (x1, y1, z1) = frm, to
        back = dict(more, share=f"{name}_n", paint=None)
        if more.get("rot"):
            back["origin"] = [more["origin"][0], more["origin"][1], 16 - more["origin"][2]]
            back["rot"] = (-more["rot"][0], more["rot"][1], more["rot"][2])
        return [cube(f"{name}_n", frm, to, mat, **more), cube(f"{name}_s", (x0, y0, 16 - z1), (x1, y1, 16 - z0), mat, **back)]

    return [
        cube("foot", (2, 0, 2), (14, 2, 14), "t_stone", fill=stone_fill, paint=TOTEM_FOOT),
        cube("plinth", (3, 2, 3), (13, 4, 13), "t_stone", fill=stone_fill, paint=TOTEM_RUNES),
        # the bear
        cube("bear", (3, 4, 3), (13, 13, 13), "t_walnut", fill=grain_fill, paint=TOTEM_BEAR),
        *both("bear_brow", (3, 11, 2), (13, 13, 3), "t_walnut", fill=flat_fill,
              paint=carve("t_walnut", north=["HHHHHHHHHH", "SDDSSSSDDS"])),
        *both("bear_snout", (6, 7, 1), (10, 10, 3), "t_oak", fill=flat_fill,
              paint=carve("t_oak", north=["HHHH", "MDDM", "SSSS"])),
        *both("bear_jaw", (4, 4, 2), (12, 7, 3), "t_oak", fill=flat_fill,
              paint=carve("t_oak", north=["WWDWWDWW", "BBDBBDBB", "SSSSSSSS"], up=["WWDWWDWW"])),
        cube("bear_ear_w", (1, 9, 6), (3, 13, 10), "t_walnut", fill=flat_fill,
             paint=carve("t_walnut", side=[".HH.", "HOOS", "HOOS", ".SS."])),
        cube("bear_ear_e", (13, 9, 6), (15, 13, 10), "t_walnut", share="bear_ear_w"),
        cube("ring_low", (2, 13, 2), (14, 14, 14), "t_gold", fill=flat_fill,
             paint=carve("t_gold", north=["HMSMHMSMHMSM"], side=["HMSMHMSMHMSM"], up=["HHHHHHHHHHHH", *["HMMMMMMMMMMH"] * 10, "HHHHHHHHHHHH"])),
        # the warrior
        cube("warrior", (4, 14, 4), (12, 21, 12), "t_oak", fill=grain_fill, paint=TOTEM_WARRIOR),
        *both("warrior_brow", (4, 19, 3), (12, 21, 4), "t_teal", fill=flat_fill,
              paint=carve("t_teal", north=["HHHHHHHH", "MSMMMMSM"])),
        *both("warrior_nose", (7, 15, 3), (9, 19, 4), "t_oak", fill=flat_fill,
              paint=carve("t_oak", north=["HM", "HM", "HM", "SS"])),
        *both("tusk_e", (11, 14, 3), (12, 17, 4), "t_bone", fill=flat_fill,
              paint=carve("t_bone", north=["H", "M", "S"], side=["H", "M", "S"])),
        cube("tusk_w_n", (4, 14, 3), (5, 17, 4), "t_bone", share="tusk_e_n"),
        cube("tusk_w_s", (4, 14, 12), (5, 17, 13), "t_bone", share="tusk_e_n"),
        # a gold boss in the middle of the sun painted on each side
        cube("earring_w", (3, 17, 7), (4, 19, 9), "t_gold", fill=flat_fill, paint=carve("t_gold", side=["HM", "MS"])),
        cube("earring_e", (12, 17, 7), (13, 19, 9), "t_gold", share="earring_w"),
        cube("ring_high", (3, 21, 3), (13, 22, 13), "t_gold", fill=flat_fill,
             paint=carve("t_gold", north=["HMSMHMSMHM"], side=["HMSMHMSMHM"], up=["MMMMMMMMMM"] * 10)),
        # the thunderbird
        cube("bird", (4, 22, 4), (12, 28, 12), "t_walnut", fill=grain_fill, paint=TOTEM_BIRD),
        *both("beak", (7, 22, 1), (9, 25, 4), "t_gold", fill=flat_fill, origin=[8, 25, 4], rot=(-22.5, 0, 0),
              paint=carve("t_gold", north=["HH", "MM", "SS"], side=["HHM", "MMS", "DSS"])),
        cube("wing_w", (-4, 21, 7), (4, 27, 9), "t_walnut", fill=flat_fill, origin=[4, 22, 8], rot=(0, 0, -22.5), paint=TOTEM_WING),
        cube("wing_e", (12, 21, 7), (20, 27, 9), "t_walnut", origin=[12, 22, 8], rot=(0, 0, 22.5), share="wing_w", mirror=True),
        cube("horn_w", (4, 28, 7), (6, 31, 9), "t_bone", fill=flat_fill, origin=[5, 28, 8], rot=(0, 0, 22.5),
             paint=carve("t_bone", north=["HM", "MM", "SS"], side=["HM", "MM", "SS"])),
        cube("horn_e", (10, 28, 7), (12, 31, 9), "t_bone", origin=[11, 28, 8], rot=(0, 0, -22.5), share="horn_w", mirror=True),
        cube("plume", (7, 28, 7), (9, 31, 9), "t_ochre", fill=flat_fill, paint=carve("t_ochre", north=["UU", "HH", "MS"], side=["UU", "HH", "MS"], up=["UU", "UU"])),
    ]


def teeth_paint_long(img, R, rng, long_faces, strip_axis_vertical):
    """Saw teeth with transparent gaps on the two long faces + the up strip."""
    lt = MATS["iron_lt"]
    for f in long_faces:
        x0, y0, w, h = R[f]
        for c0 in range(0, w - 1, 3):
            put(img, x0 + c0, y0 + 0, lt["light"])      # tooth tip
            put(img, x0 + c0, y0 + 1, lt["base"])
            put(img, x0 + c0 + 1, y0 + 1, lt["base"])
        # clear gaps
        for c0 in range(0, w, 3):
            if c0 + 2 < w:
                put(img, x0 + c0 + 2, y0 + 0, CLEAR)
                put(img, x0 + c0 + 2, y0 + 1, CLEAR)
            put(img, x0 + c0 + 1, y0 + 0, CLEAR)
    x0, y0, w, h = R["up"]
    n = max(w, h)
    for i in range(n):
        keep = i % 3 == 0
        if strip_axis_vertical:
            if not keep:
                put(img, x0, y0 + i, CLEAR)
                if w > 1:
                    put(img, x0 + 1, y0 + i, CLEAR)
        else:
            if not keep:
                put(img, x0 + i, y0, CLEAR)
                if h > 1:
                    put(img, x0 + i, y0 + 1, CLEAR)


def rune_paint(img, R, rng):
    m = MATS["runefx"]
    x0, y0, w, d = R["up"]
    ring = [(2, 0), (3, 0), (1, 1), (4, 1), (0, 2), (5, 2),
            (0, 3), (5, 3), (1, 4), (4, 4), (2, 5), (3, 5)]
    rect_fill(img, x0, y0, w, d, MATS["iron"]["deep"])
    for dx, dy in ring:
        put(img, x0 + dx, y0 + dy, m["base"])
    for dx, dy in ((2, 2), (3, 2), (2, 3), (3, 3)):
        put(img, x0 + dx, y0 + dy, m["light"])


def ball_paint(img, R, rng):
    lt = MATS["iron_lt"]["base"]
    for f in ("north", "south", "east", "west"):
        x0, y0, w, h = R[f]
        for _ in range(3):
            put(img, x0 + rng.randrange(w), y0 + rng.randrange(h), lt)


def lamp_paint(img, R, rng):
    x0, y0, w, d = R["up"]
    rect_fill(img, x0, y0, w, d, MATS["lamp"]["light"])


def meteor_post(img, rng):
    """Glowing cracks over the whole crust canvas."""
    m = MATS["runefx"]
    emb = MATS["ember"]
    for _ in range(14):
        x = rng.randrange(img.width)
        y = rng.randrange(img.height)
        dx = rng.choice((-1, 1))
        for step in range(rng.randrange(14, 26)):
            if img.getpixel((x % img.width, y % img.height))[3] == 0:
                break
            col = emb["dark"] if rng.random() < 0.35 else m["base"]
            put(img, x % img.width, y % img.height, col)
            x += dx if rng.random() < 0.7 else 0
            y += rng.choice((-1, 0, 1))
    for _ in range(40):
        x = rng.randrange(img.width)
        y = rng.randrange(img.height)
        if img.getpixel((x, y))[3] != 0:
            put(img, x, y, m["dark"])


# ---------------------------------------------------------------- model specs

MODELS = {
    "totem": dict(tex=(64, 128), export=False, cubes=totem_cubes()),
    "trap": dict(tex=(64, 64), export=False, cubes=[
        cube("plate", (1, 0, 1), (15, 1.5, 15), "iron"),
        cube("plate2", (2.5, 0, 2.5), (13.5, 1.5, 13.5), "iron",
             origin=[8, 0.75, 8], rot=(0, 45, 0)),
        cube("jaw_n", (2, 0, 1.5), (14, 5, 2.5), "iron", origin=[8, 0, 2], rot=(-45, 0, 0),
             paint=lambda i, R, g: teeth_paint_long(i, R, g, ("north", "south"), False)),
        cube("jaw_s", (2, 0, 13.5), (14, 5, 14.5), "iron", origin=[8, 0, 14], rot=(45, 0, 0),
             share="jaw_n"),
        cube("jaw_e", (13.5, 0, 2), (14.5, 5, 14), "iron", origin=[14, 0, 8], rot=(0, 0, -45),
             paint=lambda i, R, g: teeth_paint_long(i, R, g, ("east", "west"), True)),
        cube("jaw_w", (1.5, 0, 2), (2.5, 5, 14), "iron", origin=[2, 0, 8], rot=(0, 0, 45),
             share="jaw_e"),
        cube("rune", (5, 1.5, 5), (11, 2.5, 11), "iron", paint=rune_paint),
        cube("spring_e", (13.5, 0, 6.5), (15.5, 2.5, 9.5), "iron"),
        cube("spring_w", (0.5, 0, 6.5), (2.5, 2.5, 9.5), "iron", share="spring_e"),
    ]),
    "mine": dict(tex=(32, 32), export=False, cubes=[
        cube("ball", (5, 0, 5), (11, 6, 11), "iron", paint=ball_paint),
        cube("ball2", (5.5, 0, 5.5), (10.5, 6, 10.5), "iron", origin=[8, 3, 8], rot=(0, 45, 0)),
        cube("spike_e", (11, 2.5, 7.5), (12, 3.5, 8.5), "iron_lt"),
        cube("spike_w", (4, 2.5, 7.5), (5, 3.5, 8.5), "iron_lt", share="spike_e"),
        cube("spike_n", (7.5, 2.5, 4), (8.5, 3.5, 5), "iron_lt", share="spike_e"),
        cube("spike_s", (7.5, 2.5, 11), (8.5, 3.5, 12), "iron_lt", share="spike_e"),
        cube("spike_d1", (11, 4, 7.5), (12, 5, 8.5), "iron_lt", origin=[8, 3, 8],
             rot=(0, 45, 0), share="spike_e"),
        cube("spike_d2", (4, 4, 7.5), (5, 5, 8.5), "iron_lt", origin=[8, 3, 8],
             rot=(0, 45, 0), share="spike_e"),
        cube("spike_d3", (7.5, 4, 4), (8.5, 5, 5), "iron_lt", origin=[8, 3, 8],
             rot=(0, 45, 0), share="spike_e"),
        cube("spike_d4", (7.5, 4, 11), (8.5, 5, 12), "iron_lt", origin=[8, 3, 8],
             rot=(0, 45, 0), share="spike_e"),
        cube("lamp", (7, 6, 7), (9, 8, 9), "lamp", paint=lamp_paint),
    ]),
    "meteor": dict(tex=(64, 64), post=meteor_post, export=False, cubes=[
        cube("core", (2, 0, 2), (14, 10, 14), "rock"),
        cube("shard1", (1.5, 0, 1.5), (14.5, 8, 14.5), "rock", origin=[8, 4, 8], rot=(0, 45, 0)),
        cube("shard2", (3, 2, 3), (13, 10, 13), "rock", origin=[8, 6, 8], rot=(0, 0, 22.5)),
        cube("shard3", (3, 2, 3), (13, 10, 13), "rock", origin=[8, 6, 8], rot=(-22.5, 0, 0),
             share="shard2"),
    ]),
}


if __name__ == "__main__":
    build(MODELS, sys.argv[1:])
