"""What the 3D models of the pack are made with (art/models, docs/combat): cubes with a
painted box-UV texture, written out as a model of the game, with a picture to look at.

A model is a spec: `dict(tex=(width, height), cubes=[cube(...), ...])`, in a file of this
folder that lists its models in `MODELS = {name: spec}` (the first ones are still in
tools/build_thing_textures.py). `python tools/build_thing_textures.py <name> ...` builds them:

  art/models/<name>/texture.png     the painted texture (16 px for a block)
  art/models/<name>/model.json      the model of the game (frame 0)
  art/models/<name>/model_<n>.json  its other frames, when the spec has `frames`
  art/models/<name>/preview.png     the model drawn from a few sides, each frame a row
  art/models/_ops/<name>.json       the same cubes as operations for mcp__bbmodel_edit

and, when every model is built (no name given), art/models/preview.png: all of them side by
side from the front left, each with its name.

Space of a model: 16 units are one block; x grows to the east, y up, z to the south. A model
stands on y 0, around x 8 and z 8, and looks to the north: its front is its -z side (an item
display that shows it turns that side ahead, its +x side to the right). A cube stays between
-16 and 32 on every axis. A cube turns around its `origin` by `rot` = (x, y, z) degrees, any
angle: about x first, then y, then z (one axis is the usual case).

A spec can also have
  frames  a list, one entry for each frame, of {cube name: changes}: `move` (dx, dy, dz),
          `frm`, `to`, `origin`, `rot`, `hide`. Frame 0 is the list's first entry ({} for the
          model as it is written). The texture is the same for every frame.
  post    a function (image, rng) run over the whole texture at the end
  palette for a ramp model: the palette its preview is drawn in (the texture stays grey)
  export  False: its model.json is not written (the first models keep the one Blockbench made)

A texture drawn in greys only (the "ramp" materials) has no colour of its own: the build of
the pack colours it with the palette of the effect that shows it (landryl/palette.py: grey 56 is
the outline, 108 the edge, 170 the main colour, 214 light, 255 the core).
"""
import base64
import importlib
import io
import json
import math
import random
import sys
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
from landryl.palette import colourize  # noqa: E402
MODELS_DIR = ROOT / "art" / "models"
OPS_DIR = MODELS_DIR / "_ops"
FACES = ("north", "east", "south", "west", "up", "down")
LOW, HIGH = -16, 32  # where the game lets a cube be


def C(h, a=255):
    return (int(h[0:2], 16), int(h[2:4], 16), int(h[4:6], 16), a)


def grey(level, a=255):
    return (level, level, level, a)


MATS = {
    "wood":       dict(light=C("be6f38"), base=C("a05326"), dark=C("642e17"), deep=C("4a1d0e")),
    "wood_dark":  dict(light=C("924a22"), base=C("642e17"), dark=C("4a1d0e"), deep=C("2e1108")),
    "plank":      dict(light=C("ee8f4d"), base=C("c37038"), dark=C("88441d"), deep=C("592a12")),
    "plank_dark": dict(light=C("a75827"), base=C("88441d"), dark=C("592a12"), deep=C("3c1c0c")),
    "iron":       dict(light=C("4f4853"), base=C("3b353e"), dark=C("262229"), deep=C("16131a")),
    "iron_lt":    dict(light=C("b7aeb2"), base=C("988d90"), dark=C("6e6468"), deep=C("4a4347")),
    "amber":      dict(light=C("ffe99c"), base=C("ffc83c"), dark=C("e89a1e"), deep=C("b86f12")),
    "runefx":     dict(light=C("ffd27a"), base=C("ff8c1e"), dark=C("d85e10"), deep=C("8a3a0a")),
    "lamp":       dict(light=C("ff8c7a"), base=C("ff3c3c"), dark=C("c01420"), deep=C("7a0a14")),
    "powder":     dict(light=C("f4e3b0"), base=C("e6ca86"), dark=C("b5934f"), deep=C("7d6134")),
    "fuse":       dict(light=C("6c635d"), base=C("433f40"), dark=C("2b2829"), deep=C("1a1718")),
    "ember":      dict(light=C("ffffef"), base=C("ffeda4"), dark=C("ffd54a"), deep=C("e99f3f")),
    "fletch":     dict(light=C("fffaf0"), base=C("e9e2d4"), dark=C("b8ab96"), deep=C("8d7f6c")),
    "rock":       dict(light=C("51363a"), base=C("3a2c31"), dark=C("241d24"), deep=C("15101a")),
    # the totem: two woods, its stone foot, and what it is painted and inlaid with
    "t_oak":      dict(light=C("c98d4f"), base=C("a66b36"), dark=C("7a4a25"), deep=C("4c2b15")),
    "t_walnut":   dict(light=C("8e5a34"), base=C("6c4126"), dark=C("4b2c19"), deep=C("2d1a0e")),
    "t_stone":    dict(light=C("8f887e"), base=C("6e6861"), dark=C("4d4944"), deep=C("2f2c2a")),
    "t_gold":     dict(light=C("f7d774"), base=C("e3aa2e"), dark=C("b0761a"), deep=C("7a4f10")),
    "t_bone":     dict(light=C("fff7e0"), base=C("e9dcb6"), dark=C("b8a57c"), deep=C("857552")),
    "t_ochre":    dict(light=C("e36f44"), base=C("c4472c"), dark=C("8e2c1c"), deep=C("5c1a12")),
    "t_teal":     dict(light=C("74d8c4"), base=C("31a896"), dark=C("1d7468"), deep=C("104a44")),
    "t_glow":     dict(light=C("fff3b0"), base=C("ffd23f"), dark=C("ff9d1e"), deep=C("d9681a")),
    # greys a palette colours (landryl/palette.py TONES): the body of a ramp model, and its hottest part
    "ramp":       dict(light=grey(214), base=grey(170), dark=grey(108), deep=grey(56)),
    "ramp_core":  dict(light=grey(255), base=grey(255), dark=grey(214), deep=grey(170)),
    "ramp_dim":   dict(light=grey(170), base=grey(108), dark=grey(56), deep=grey(56)),
}

CLEAR = (0, 0, 0, 0)


def cube(name, frm, to, mat, origin=None, rot=None, share=None, paint=None, face_mats=None, fill=None, mirror=False,
         glow=None, shade=None, faces=None):
    """fill: what fills a face before it is painted (default: fill_face, the noise of the
    material); mirror: its box UV is mirrored (the other one of a pair that shares a region);
    share: the name of the cube whose region of the texture it takes (same size); glow: the
    light it gives off, 0-15 (15: as bright in the dark as in the sun); shade False: no side
    of it is darker than another; faces: the only faces it has (default: the six)."""
    return dict(name=name, frm=list(frm), to=list(to), mat=mat, origin=origin, rot=rot, share=share, paint=paint,
                face_mats=face_mats or {}, fill=fill, mirror=mirror, glow=glow, shade=shade, faces=faces)


def dims(c):
    return [c["to"][i] - c["frm"][i] for i in range(3)]


def pack(cubes, tw, th):
    """Shelf-pack box-UV regions; cubes with share= copy the source region. A region is as
    large as the faces drawn in it (face_rects: each side of the cube rounded up on its own),
    so that no face reaches into the region of another cube or out of the texture: the game
    refuses a model with a face outside its texture (it shows the purple and black cube)."""
    regions = {}
    x = y = shelf = 0
    for c in cubes:
        if c["share"]:
            regions[c["name"]] = regions[c["share"]]
            c["uv"] = regions[c["share"]]
            continue
        sx, sy, sz = dims(c)
        w = 2 * (math.ceil(sx) + math.ceil(sz))
        h = math.ceil(sy) + math.ceil(sz)
        if w > tw:
            raise ValueError(f"cube {c['name']}: its faces are {w} px wide side by side, the texture {tw}")
        if x + w > tw:
            y += shelf
            x = 0
            shelf = 0
        if y + h > th:
            raise ValueError(f"texture overflow at cube {c['name']} ({w}x{h} at y={y})")
        regions[c["name"]] = (x, y)
        c["uv"] = (x, y)
        x += w
        shelf = max(shelf, h)


def face_rects(c, size=math.ceil):
    """Box-UV face rectangles (x, y, w, h) in texture pixels."""
    u, v = c["uv"]
    sx, sy, sz = dims(c)
    w, h, d = size(sx), size(sy), size(sz)
    return {
        "up":    (u + d, v, w, d),
        "down":  (u + d + w, v, w, d),
        "east":  (u, v + d, d, h),
        "north": (u + d, v + d, w, h),
        "west":  (u + d + w, v + d, d, h),
        "south": (u + 2 * d + w, v + d, w, h),
    }


def put(img, x, y, color):
    if 0 <= x < img.width and 0 <= y < img.height:
        img.putpixel((x, y), color)


def noise_fill(img, rect, choices, rng):
    x0, y0, w, h = rect
    total = sum(wt for _, wt in choices)
    for yy in range(y0, y0 + h):
        for xx in range(x0, x0 + w):
            r = rng.uniform(0, total)
            acc = 0
            for col, wt in choices:
                acc += wt
                if r <= acc:
                    put(img, xx, yy, col)
                    break


def fill_face(img, rect, mat, face, rng):
    m = MATS[mat]
    if face == "up":
        noise_fill(img, rect, [(m["light"], 70), (m["base"], 30)], rng)
    elif face == "down":
        noise_fill(img, rect, [(m["dark"], 70), (m["deep"], 30)], rng)
    else:
        noise_fill(img, rect, [(m["base"], 72), (m["dark"], 18), (m["light"], 10)], rng)


# ---------------------------------------------------------------- paint helpers

def rect_fill(img, x0, y0, w, h, color):
    for yy in range(y0, y0 + h):
        for xx in range(x0, x0 + w):
            put(img, xx, yy, color)


# Drawn, not sprinkled: flat tones with a little grain, the top edge of a face lit and its
# bottom edge in shade, and the carving of each face written out pixel by pixel.
def grain_fill(img, rect, mat, face, rng):
    """Carved wood: short streaks of grain down the sides."""
    m = MATS[mat]
    x0, y0, w, h = rect
    for yy in range(h):
        for xx in range(w):
            if face == "up":
                col = m["light"]
            elif face == "down":
                col = m["deep"]
            else:
                streak = (xx * 7 + (yy // 3) * 4) % 11
                col = m["light"] if streak == 0 else m["dark"] if streak in (5, 9) else m["base"]
                if yy == 0 and h > 2:
                    col = m["light"]
                if yy == h - 1 and h > 2:
                    col = m["dark"]
            put(img, x0 + xx, y0 + yy, col)


def stone_fill(img, rect, mat, face, rng):
    """Worn stone: a few flecks, always the same ones."""
    m = MATS[mat]
    x0, y0, w, h = rect
    for yy in range(h):
        for xx in range(w):
            fleck = (xx * 13 + yy * 7 + xx * yy * 3) % 10
            if face == "up":
                col = m["base"] if fleck == 0 else m["light"]
            elif face == "down":
                col = m["deep"]
            else:
                col = m["light"] if yy == 0 else m["dark"] if fleck in (0, 6) else m["base"]
            put(img, x0 + xx, y0 + yy, col)


def flat_fill(img, rect, mat, face, rng):
    """One tone a face: lit on top, dark below."""
    m = MATS[mat]
    x0, y0, w, h = rect
    rect_fill(img, x0, y0, w, h, m["light"] if face == "up" else m["dark"] if face == "down" else m["base"])


def clear_fill(img, rect, mat, face, rng):
    """Nothing: the face is see-through until it is painted."""
    x0, y0, w, h = rect
    rect_fill(img, x0, y0, w, h, CLEAR)


# the letters of a carving: of the material of the cube (H lit, M plain, S in shade, D cut deep),
# then the inlays and the paints; X is a hole, a dot leaves the fill
INLAYS = {
    "g": ("t_glow", "light"), "G": ("t_glow", "base"), "k": ("t_glow", "dark"),
    "Q": ("t_ochre", "light"), "O": ("t_ochre", "base"), "o": ("t_ochre", "dark"),
    "U": ("t_teal", "light"), "T": ("t_teal", "base"), "t": ("t_teal", "dark"),
    "W": ("t_bone", "light"), "B": ("t_bone", "base"), "b": ("t_bone", "dark"),
    "Z": ("t_gold", "light"), "Y": ("t_gold", "base"), "y": ("t_gold", "dark"),
}
OWN = {"H": "light", "M": "base", "S": "dark", "D": "deep"}


def art(img, rect, rows, mat, inlays=None):
    """Paints a face from rows of letters, its top row first. `inlays`: what the letters that
    are not of the material stand for, {letter: (material, tone)} (default: INLAYS)."""
    inlays = INLAYS if inlays is None else inlays
    x0, y0, w, h = rect
    if len(rows) != h or any(len(row) != w for row in rows):
        raise ValueError(f"a carving of {len(rows)} rows of {[len(row) for row in rows]} letters for a face {w} wide and {h} tall")
    for r, row in enumerate(rows):
        for c, letter in enumerate(row):
            if letter == "X":
                put(img, x0 + c, y0 + r, CLEAR)
            elif letter in OWN:
                put(img, x0 + c, y0 + r, MATS[mat][OWN[letter]])
            elif letter != ".":
                inlay, tone = inlays[letter]
                put(img, x0 + c, y0 + r, MATS[inlay][tone])


def carve(mat, north=None, side=None, up=None, down=None, south=None, east=None, west=None, inlays=None):
    """A paint function for a cube of a material: the carving of its front (the back gets the
    same, as one sees it from behind, unless `south` gives its own), of its sides (`side` for
    both, or `east` and `west`), of its top and of its underside. Each is rows of letters, the
    top row first, as wide and as tall as the face in pixels; a side face is read as one sees
    it from outside (the north face: its left is the east)."""
    def mirrored(rows):
        return [row[::-1] for row in rows]

    def paint(img, R, rng):
        shown = (("north", north), ("south", south or (north and mirrored(north))), ("east", east or side),
                 ("west", west or (side and mirrored(side))), ("up", up), ("down", down))
        for face, rows in shown:
            if rows:
                art(img, R[face], rows, mat, inlays)
    return paint


# ---------------------------------------------------------------- the model of the game

def _number(value):
    value = round(float(value), 4)
    return int(value) if value.is_integer() else value


def posed(c, change):
    """A cube as a frame changes it: (frm, to, origin, rot), or None when the frame hides it."""
    if change.get("hide"):
        return None
    frm, to = list(change.get("frm", c["frm"])), list(change.get("to", c["to"]))
    origin = change.get("origin", c["origin"])
    rot = change.get("rot", c["rot"])
    move = change.get("move")
    if move:
        frm = [frm[i] + move[i] for i in range(3)]
        to = [to[i] + move[i] for i in range(3)]
        origin = None if origin is None else [origin[i] + move[i] for i in range(3)]
    return frm, to, origin, rot


def face_uvs(c, tw, th, size=math.ceil):
    """The uv of each face in the units of a model of the game (0-16 across the texture): what
    Blockbench writes for a box UV. Sides: the rectangle as it is; top: turned half a turn;
    underside: upside down. A mirrored cube swaps left and right, and its east and west."""
    rects = face_rects(c, size)
    uvs = {}
    for face in FACES:
        x, y, w, h = rects[face]
        if c["mirror"] and face in ("east", "west"):
            x, y, w, h = rects["west" if face == "east" else "east"]
        if face == "up":
            uv = [x + w, y + h, x, y]
        elif face == "down":
            uv = [x + w, y, x, y + h]
        else:
            uv = [x, y, x + w, y + h]
        if c["mirror"]:
            uv[0], uv[2] = uv[2], uv[0]
        if min(x, y) < 0 or x + w > tw or y + h > th:
            raise ValueError(f"cube {c['name']}: its {face} face ({w}x{h} at {x}, {y}) leaves the texture ({tw}x{th})")
        uvs[face] = [_number(uv[0] * 16 / tw), _number(uv[1] * 16 / th), _number(uv[2] * 16 / tw), _number(uv[3] * 16 / th)]
    return uvs


def elements(cubes, tw, th, frame=None, size=math.ceil):
    """The cubes as the elements of a model of the game, in a frame ({cube name: changes})."""
    made = []
    for c in cubes:
        pose = posed(c, (frame or {}).get(c["name"], {}))
        if pose is None:
            continue
        frm, to, origin, rot = pose
        for axis in range(3):
            if min(frm[axis], to[axis]) < LOW or max(frm[axis], to[axis]) > HIGH:
                raise ValueError(f"cube {c['name']}: {frm} to {to} leaves the space of a model ({LOW} to {HIGH})")
        element = {"name": c["name"], "from": [_number(v) for v in frm], "to": [_number(v) for v in to]}
        if rot and any(rot):
            pivot = [_number(v) for v in (origin or [(frm[i] + to[i]) / 2 for i in range(3)])]
            turned = [axis for axis in range(3) if rot[axis]]
            if len(turned) == 1:
                element["rotation"] = {"angle": _number(rot[turned[0]]), "axis": "xyz"[turned[0]], "origin": pivot}
            else:
                element["rotation"] = {"x": _number(rot[0]), "y": _number(rot[1]), "z": _number(rot[2]), "origin": pivot}
        uvs = face_uvs(c, tw, th, size)
        element["faces"] = {face: {"uv": uvs[face], "texture": "#0"} for face in FACES if c["faces"] is None or face in c["faces"]}
        if c["shade"] is not None:
            element["shade"] = bool(c["shade"])
        if c["glow"] is not None:
            element["light_emission"] = int(c["glow"])
        made.append(element)
    return made


def game_model(name, cubes, tw, th, frame=None):
    return {"texture_size": [tw, th], "textures": {"0": f"weapons:thing/{name}", "particle": f"weapons:thing/{name}"},
            "elements": elements(cubes, tw, th, frame)}


# ---------------------------------------------------------------- the picture

def _matrix(rot):
    """Turn by (x, y, z) degrees: about x first, then y, then z (as the game does)."""
    ax, ay, az = (math.radians(v) for v in rot)
    cx, sx, cy, sy, cz, sz = math.cos(ax), math.sin(ax), math.cos(ay), math.sin(ay), math.cos(az), math.sin(az)
    rx = ((1, 0, 0), (0, cx, -sx), (0, sx, cx))
    ry = ((cy, 0, sy), (0, 1, 0), (-sy, 0, cy))
    rz = ((cz, -sz, 0), (sz, cz, 0), (0, 0, 1))

    def times(a, b):
        return tuple(tuple(sum(a[i][k] * b[k][j] for k in range(3)) for j in range(3)) for i in range(3))
    return times(rz, times(ry, rx))


def _turn(matrix, point, origin):
    moved = [point[i] - origin[i] for i in range(3)]
    return tuple(sum(matrix[i][k] * moved[k] for k in range(3)) + origin[i] for i in range(3))


def _corners(face, a, b):
    """The corners of a face of the box a-b, as its picture lies on it seen from outside: top
    left, top right, bottom right, bottom left."""
    (x0, y0, z0), (x1, y1, z1) = a, b
    return {
        "north": ((x1, y1, z0), (x0, y1, z0), (x0, y0, z0), (x1, y0, z0)),
        "south": ((x0, y1, z1), (x1, y1, z1), (x1, y0, z1), (x0, y0, z1)),
        "west":  ((x0, y1, z0), (x0, y1, z1), (x0, y0, z1), (x0, y0, z0)),
        "east":  ((x1, y1, z1), (x1, y1, z0), (x1, y0, z0), (x1, y0, z1)),
        "up":    ((x0, y1, z0), (x1, y1, z0), (x1, y1, z1), (x0, y1, z1)),
        "down":  ((x0, y0, z1), (x1, y0, z1), (x1, y0, z0), (x0, y0, z0)),
    }[face]


NORMALS = {"north": (0, 0, -1), "south": (0, 0, 1), "west": (-1, 0, 0), "east": (1, 0, 0), "up": (0, 1, 0), "down": (0, -1, 0)}
# the views of a preview: (name, degrees the camera is turned from the front to the east side, degrees it looks down)
VIEWS = (("front left", -35, 25), ("front", 0, 0), ("side", 90, 0), ("back right", 145, 25), ("top", 0, 90))


def _quads(model):
    """The faces of a model of the game: (corners, uv, normal, bright)."""
    for element in model["elements"]:
        a, b = element["from"], element["to"]
        rotation = element.get("rotation")
        matrix, origin = None, (0, 0, 0)
        if rotation:
            origin = rotation["origin"]
            if "axis" in rotation:
                rot = [0, 0, 0]
                rot["xyz".index(rotation["axis"])] = rotation["angle"]
            else:
                rot = [rotation["x"], rotation["y"], rotation["z"]]
            matrix = _matrix(rot)
        bright = element.get("light_emission", 0) >= 12 or element.get("shade") is False
        for face, shown in element["faces"].items():
            corners = _corners(face, a, b)
            normal = NORMALS[face]
            if matrix:
                corners = tuple(_turn(matrix, corner, origin) for corner in corners)
                normal = _turn(matrix, normal, (0, 0, 0))
            yield corners, shown["uv"], normal, bright


def render(model, texture, turn=-35, down=25, zoom=8, margin=6, floor=True):
    """A model of the game drawn as an item display shows it, without perspective. `turn`:
    degrees the camera goes around the model from its front (0) towards its east side;
    `down`: degrees it looks down."""
    t, d = math.radians(turn), math.radians(down)
    right = (-math.cos(t), 0.0, -math.sin(t))
    ahead = (-math.sin(t), 0.0, math.cos(t))  # where the camera looks, along the ground
    up = (ahead[0] * math.sin(d), math.cos(d), ahead[2] * math.sin(d))
    view = (ahead[0] * math.cos(d), -math.sin(d), ahead[2] * math.cos(d))

    def dot(a, b):
        return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]

    def flat(point):
        return dot(point, right), dot(point, up), dot(point, view)

    tw, th = texture.size
    quads = []
    for corners, uv, normal, bright in _quads(model):
        if dot(normal, view) >= -1e-6:
            continue  # it faces away
        shade = 1.0 if bright else 0.8 * normal[2] ** 2 + 0.6 * normal[0] ** 2 + (1.0 if normal[1] > 0 else 0.5) * normal[1] ** 2
        quads.append(([flat(corner) for corner in corners], uv, shade))
    ground = [flat(corner) for corner in ((0, 0, 0), (16, 0, 0), (16, 0, 16), (0, 0, 16))]
    points = [point for quad, _, _ in quads for point in quad] + (ground if floor else [])
    if not points:
        return Image.new("RGBA", (16, 16), (40, 44, 52, 255))
    left, top = min(p[0] for p in points), max(p[1] for p in points)
    width = math.ceil((max(p[0] for p in points) - left) * zoom) + 2 * margin
    height = math.ceil((top - min(p[1] for p in points)) * zoom) + 2 * margin
    image = Image.new("RGBA", (width, height), (40, 44, 52, 255))

    def screen(point):
        return (point[0] - left) * zoom + margin, (top - point[1]) * zoom + margin

    if floor:  # the block the model stands on, for the size
        ImageDraw.Draw(image).polygon([screen(point) for point in ground], outline=(70, 76, 90, 255))
    pixels = image.load()
    source = texture.load()
    depth = {}
    quads.sort(key=lambda quad: -max(point[2] for point in quad[0]))  # the farthest first
    for corners, uv, shade in quads:
        (ax, ay), (bx, by), (cx, cy) = screen(corners[0]), screen(corners[1]), screen(corners[3])
        za, zb, zc = corners[0][2], corners[1][2], corners[3][2]
        ex, ey, fx, fy = bx - ax, by - ay, cx - ax, cy - ay
        det = ex * fy - ey * fx
        if abs(det) < 1e-9:
            continue
        xs = [screen(corner)[0] for corner in corners]
        ys = [screen(corner)[1] for corner in corners]
        u1, v1, u2, v2 = uv[0] * tw / 16, uv[1] * th / 16, uv[2] * tw / 16, uv[3] * th / 16
        for py in range(max(0, math.floor(min(ys))), min(height, math.ceil(max(ys)))):
            for px in range(max(0, math.floor(min(xs))), min(width, math.ceil(max(xs)))):
                qx, qy = px + 0.5 - ax, py + 0.5 - ay
                s = (qx * fy - qy * fx) / det
                r = (ex * qy - ey * qx) / det
                if not (0 <= s <= 1 and 0 <= r <= 1):
                    continue
                z = za + s * (zb - za) + r * (zc - za)
                if (px, py) in depth and depth[(px, py)] <= z:
                    continue
                tx = min(max(math.floor(u1 + s * (u2 - u1)), math.floor(min(u1, u2))), max(math.ceil(max(u1, u2)) - 1, math.floor(min(u1, u2))))
                ty = min(max(math.floor(v1 + r * (v2 - v1)), math.floor(min(v1, v2))), max(math.ceil(max(v1, v2)) - 1, math.floor(min(v1, v2))))
                if not (0 <= tx < tw and 0 <= ty < th):
                    continue
                red, green, blue, alpha = source[tx, ty]
                if alpha == 0:
                    continue
                colour = (round(red * shade), round(green * shade), round(blue * shade))
                if alpha < 255:
                    under = pixels[px, py]
                    colour = tuple(round(colour[i] * alpha / 255 + under[i] * (1 - alpha / 255)) for i in range(3))
                pixels[px, py] = (*colour, 255)
                if alpha >= 128:
                    depth[(px, py)] = z
    return image


def preview(models, texture, zoom=8):
    """The frames of a model, each a row of its views."""
    rows = [[render(model, texture, turn, down, zoom) for _, turn, down in VIEWS] for model in models]
    gap = 10
    width = max(sum(picture.width + gap for picture in row) for row in rows) + gap
    height = sum(max(picture.height for picture in row) + gap for row in rows) + gap
    sheet = Image.new("RGBA", (width, height), (40, 44, 52, 255))
    top = gap
    for row in rows:
        left = gap
        tall = max(picture.height for picture in row)
        for picture in row:
            sheet.paste(picture, (left, top + tall - picture.height))
            left += picture.width + gap
        top += tall + gap
    return sheet


# ---------------------------------------------------------------- building

def build_model(name, spec, zoom=8):
    """Paints the texture of a model and writes it with its files (see the top of this file)."""
    tw, th = spec["tex"]
    cubes = spec["cubes"]
    names = [c["name"] for c in cubes]
    if len(set(names)) != len(names):
        raise ValueError(f"model {name}: two cubes have the same name ({sorted(n for n in set(names) if names.count(n) > 1)})")
    pack(cubes, tw, th)
    img = Image.new("RGBA", (tw, th), CLEAR)
    rng = random.Random(name)
    for c in cubes:
        if c["share"]:
            continue
        R = face_rects(c)
        for face, rect in R.items():
            (c["fill"] or fill_face)(img, rect, c["face_mats"].get(face, c["mat"]), face, rng)
        if c["paint"]:
            c["paint"](img, R, rng)
    if "post" in spec:
        spec["post"](img, rng)

    out_dir = MODELS_DIR / name
    out_dir.mkdir(parents=True, exist_ok=True)
    img.save(out_dir / "texture.png")

    frames = spec.get("frames") or [{}]
    for frame in frames:
        for changed in frame:
            if changed not in names:
                raise ValueError(f"model {name}: a frame changes the cube {changed!r}, which the model does not have")
    models = [game_model(name, cubes, tw, th, frame) for frame in frames]
    if spec.get("export", True):
        for stale in out_dir.glob("model_*.json"):
            stale.unlink()
        for index, model in enumerate(models):
            (out_dir / ("model.json" if index == 0 else f"model_{index}.json")).write_text(json.dumps(model, indent=1), encoding="utf-8")
    greys = all(r == g == b for r, g, b, a in img.getdata() if a)
    if spec.get("palette") and not greys:
        raise ValueError(f"model {name}: it names a palette, but its texture has colours of its own")
    shown = colourize(img, spec["palette"]) if spec.get("palette") else img
    preview(models, shown, zoom).save(out_dir / "preview.png")

    buf = io.BytesIO()
    img.save(buf, format="PNG")
    data_url = "data:image/png;base64," + base64.b64encode(buf.getvalue()).decode()
    ops = [{"op": "add_group", "name": "root", "origin": [8, 0, 8]}]
    for c in cubes:
        pose = posed(c, frames[0].get(c["name"], {}))
        if pose is None:
            continue
        frm, to, origin, rot = pose
        entry = {"op": "add_cube", "name": c["name"], "from": frm, "to": to, "parent": "root", "box_uv": True, "uv_offset": list(c["uv"])}
        if origin:
            entry["origin"] = origin
        if rot:
            entry["rotation"] = list(rot)
        if c["mirror"]:
            entry["mirror_uv"] = True
        ops.append(entry)
    ops.append({"op": "add_texture", "name": name, "source": data_url, "width": tw, "height": th})
    ops.append({"op": "assign_texture", "texture": name, "targets": ["root"]})
    OPS_DIR.mkdir(parents=True, exist_ok=True)
    (OPS_DIR / f"{name}.json").write_text(json.dumps({"operations": ops}, indent=1))
    print(f"{name} {tw} {th}  {len(cubes)} cubes, {len(frames)} frame(s){', a ramp (coloured by a palette)' if greys else ''}")
    return render(models[0], shown, VIEWS[0][1], VIEWS[0][2], zoom // 2)


def overview(pictures, columns=6, gap=12, label=14):
    """Every model from the front left, in the order of the names, each with its name."""
    wide = max(picture.width for picture in pictures.values()) + gap
    tall = max(picture.height for picture in pictures.values()) + label + gap
    sheet = Image.new("RGBA", (columns * wide + gap, math.ceil(len(pictures) / columns) * tall + gap), (40, 44, 52, 255))
    draw = ImageDraw.Draw(sheet)
    for place, name in enumerate(sorted(pictures)):
        picture = pictures[name]
        left, top = gap + place % columns * wide, gap + place // columns * tall
        sheet.paste(picture, (left + (wide - gap - picture.width) // 2, top + tall - gap - label - picture.height))
        draw.text((left, top + tall - gap - label + 2), name, fill=(220, 224, 232, 255))
    return sheet


def all_models(first):
    """Every model: `first` (the ones of tools/build_thing_textures.py), then the ones of the
    files of this folder."""
    models = dict(first)
    for file in sorted(Path(__file__).parent.glob("*.py")):
        if file.stem in ("kit", "__init__"):
            continue
        for name, spec in importlib.import_module(f"things.{file.stem}").MODELS.items():
            if name in models:
                raise ValueError(f"model {name} is written twice (tools/things/{file.name})")
            models[name] = spec
    return models


def build(first, names=()):
    models = all_models(first)
    for name in names:
        if name not in models:
            raise SystemExit(f"no model {name!r}: there are {', '.join(sorted(models))}")
    pictures = {}
    for name, spec in models.items():
        if not names or name in names:
            pictures[name] = build_model(name, spec)
    if not names:
        overview(pictures).save(MODELS_DIR / "preview.png")
