"""The sea of the Tidal Wave ultimate (model `sea`): one square tile of water surface, 48 by
48 units, its surface at y 1, that the game lays on the ground and stretches to 9 blocks
wide. A ramp model in the water palette. The base plane is see-through (alpha 150); four low
swells, one unit high and lying across x, ride over it with broken foam lines at their front
edges, all opaque. The three frames creep the swells and the foam 4 units towards -z each,
a third of their 12-unit spacing, so that showing 0-1-2 looks like the water flowing
forward. The surface pattern tiles along z (every period divides 48) and the x edges break
into ragged foam instead of a hard straight side."""
from things.kit import CLEAR, clear_fill, cube, grey, put, rect_fill

RIDGES = (-14, -2, 10, 22)  # the z of the front edge of each swell, 12 apart
GLASS = 150                 # the alpha of the see-through base plane


def _surface(wx, wz):
    """The colour of one cell of the still surface (wx and wz are world cells, -16..31)."""
    d = min(wx + 16, 31 - wx)
    if d <= 2:  # the ragged foam of the x edges
        e = (wz * 5 + d * 7 + (0 if wx < 8 else 3)) % 6
        if d == 0:
            return grey(255) if e < 2 else CLEAR
        if d == 1:
            return grey(255) if e < 1 else grey(214) if e < 3 else CLEAR
        if e >= 5:
            return CLEAR
        if e < 1:
            return grey(214)
    u = (wz + 14) % 12  # where the cell lies between two swells (0 is under a swell)
    if u >= 10:
        return grey(108, GLASS)  # the trough before the next swell
    if u in (6, 7) and (wx * 3 + wz) % 8 < 6:
        return grey(214, GLASS)  # a light band between the swells
    if (wx * 5 + wz * 7) % 48 == 0 and u in (3, 8):
        return grey(255)         # a sparkle
    if ((wx * 3) % 16 + (wz * 5) % 16) % 16 == 0:
        return grey(214, GLASS)
    return grey(170, GLASS)


def _base_paint(img, R, rng):
    x0, y0, w, h = R["up"]
    for r in range(h):
        for c in range(w):
            put(img, x0 + c, y0 + r, _surface(31 - c, 31 - r))
    x0, y0, w, h = R["down"]
    rect_fill(img, x0, y0, w, h, grey(108, GLASS))


def _ridge_fill(img, rect, mat, face, rng):
    """A swell before its detail: light on top and at its front, darker behind and below."""
    x0, y0, w, h = rect
    tone = {"up": 214, "north": 214, "south": 170, "down": 108}.get(face, 170)
    rect_fill(img, x0, y0, w, h, grey(tone))


def _ridge_paint(seed):
    def paint(img, R, rng):
        x0, y0, w, h = R["up"]
        for r in range(h):
            for c in range(w):
                end = min(c, w - 1 - c)
                if end < (c * 3 + r * 2 + seed) % 3:
                    col = CLEAR            # the ends fray into the edge foam
                elif (c * 5 + seed * 4) % 12 < 2:
                    col = grey(255)
                else:
                    col = grey(214)
                put(img, x0 + c, y0 + r, col)
        x0, y0, w, h = R["north"]
        for c in range(w):
            put(img, x0 + c, y0, grey(255) if (c * 3 + seed * 2) % 8 < 4 else grey(214))
    return paint


def _foam_paint(seed):
    """A broken line of foam: white flecks with alpha-0 gaps, a dimmer second row."""
    def paint(img, R, rng):
        x0, y0, w, h = R["up"]
        for r in range(h):
            for c in range(w):
                k = (c * 3 + seed * 5 + r * 7) % 16
                col = grey(255 if r == 0 else 214) if k < (9 if r == 0 else 5) else CLEAR
                if k in (2, 3) and (c + seed) % 4 == 0:
                    col = CLEAR
                put(img, x0 + c, y0 + r, col)
    return paint


def _cubes():
    made = [cube("base", (-16, 1, -16), (32, 1, 32), "ramp", faces=("up", "down"),
                 fill=clear_fill, paint=_base_paint, glow=15)]
    for i, z in enumerate(RIDGES):
        made.append(cube(f"ridge{i}", (-16, 1, z), (32, 2, z + 2), "ramp", glow=15,
                         fill=_ridge_fill, paint=_ridge_paint(i) if i < 2 else None,
                         share=None if i < 2 else f"ridge{i - 2}"))
        made.append(cube(f"foam{i}", (-16, 2.05, z - 1), (32, 2.05, z + 1), "ramp", glow=15,
                         faces=("up", "down"), fill=clear_fill,
                         paint=_foam_paint(i) if i < 2 else None,
                         share=None if i < 2 else f"foam{i - 2}"))
    return made


def _flow(dz):
    """One frame of the water: every swell and its foam moved dz towards -z, wrapping at
    the near edge (the pattern repeats every 48 units)."""
    changes = {}
    for i, z in enumerate(RIDGES):
        nz = z - dz
        if nz < -16:
            nz += 48
        changes[f"ridge{i}"] = dict(frm=[-16, 1, nz], to=[32, 2, nz + 2])
        changes[f"foam{i}"] = dict(frm=[-16, 2.05, nz - 1], to=[32, 2.05, nz + 1])
    return changes


MODELS = {"sea": dict(tex=(256, 64), palette="water", cubes=_cubes(),
                      frames=[{}, _flow(4), _flow(8)])}
