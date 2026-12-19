"""The great wave of the Tidal Wave ultimate (model `wave`): a breaking wave seen from the
side like a wave in a Japanese print, 48 units wide (x -16..32, the game stretches it to 9
blocks), standing on y 0 and rolling towards -z, its body between about z 2 and z 16.
A ramp model in the water palette; every cube glows.

Five low steps climb from the sea behind (+z) so the side view reads as one smooth rise to
the crest; the front is a dark hollow wall of water streaked downward, and the crest curls
forward over it in three sections along x, the middle one higher and further forward, each
with a two-piece lip turned a few degrees more than the piece behind it and white foam on
the outside of the curl. Frames: 0 the wave rising (the crest upright and lower, little
foam); 1 full (the lip clearly overhanging the hollow, foam fingers falling); 2 breaking
(the lip fallen forward and down, spray thrown ahead). The model is written in its frame-1
pose; frames 0 and 2 repose it."""
from things.kit import CLEAR, cube, grey, put

G = dict(glow=15)


def _swell_fill(img, rect, mat, face, rng):
    """The stepped back of the wave: streaks of water climbing towards the crest."""
    x0, y0, w, h = rect
    for c in range(w):
        k = (c * 3 + 1) % 8
        streak = grey(214) if k == 0 else grey(108) if k == 5 else grey(170)
        for r in range(h):
            if face == "down":
                col = grey(108)
            elif face == "up":
                col = streak
                if (c * 3 + r * 5) % 29 == 0:
                    col = grey(255)
            elif face == "south":
                col = grey(214) if r == 0 else grey(108) if r == h - 1 else grey(170)
                if (c * 5 + r) % 23 == 0:
                    col = grey(214)
            else:
                col = grey(170) if r < h - 1 else grey(108)
            put(img, x0 + c, y0 + r, col)


def _hollow_fill(img, rect, mat, face, rng):
    """The front wall: a dark hollow under the curl, long streaks following it down to a
    churned white foot."""
    x0, y0, w, h = rect
    for c in range(w):
        foam = (c * 3) % 16 in (0, 1)        # a trail of foam dragged down from the lip
        for r in range(h):
            if face == "north":
                col = grey(108)
                if r < 2:
                    col = grey(56)
                elif foam and r < 4 + c % 5:
                    col = grey(214)
                elif (c * 5) % 14 == 0:
                    col = grey(56)
                elif r == h - 2:
                    col = grey(170)
                elif r == h - 1:
                    col = grey(255) if (c * 3) % 4 < 2 else grey(214)
            elif face == "up":
                col = grey(214)
            elif face == "down":
                col = grey(56)
            else:
                col = grey(108)
            put(img, x0 + c, y0 + r, col)


def _crest_fill(img, rect, mat, face, rng):
    """The rising top of the wave: streaks of foam climbing its face, white on top."""
    x0, y0, w, h = rect
    for c in range(w):
        for r in range(h):
            if face == "up":
                col = grey(255) if (c * 3 + r * 2) % 5 else grey(214)
            elif face == "north":
                col = grey(214) if r < h // 2 else grey(170)
                if (c * 3) % 16 in (0, 1) and r < 2 * h // 3:
                    col = grey(255)           # a streak of foam rising to the lip
            elif face == "down":
                col = grey(108)
            else:
                k = (c * 3 + 1) % 8
                col = grey(214) if k == 0 else grey(108) if k == 5 else grey(170)
            put(img, x0 + c, y0 + r, col)


def _lip_fill(img, rect, mat, face, rng):
    """The curling lip: white along the outside of the curl, shadow beneath."""
    x0, y0, w, h = rect
    for c in range(w):
        for r in range(h):
            if face == "down":
                col = grey(108)
            elif face == "north":
                col = grey(255) if (c * 3) % 7 else grey(214)
            elif face == "up":
                col = grey(255) if r >= h // 2 else grey(214)
                if (c * 5 + r * 3) % 9 == 0:
                    col = grey(214)
            else:
                col = grey(214) if r == 0 else grey(170)
            put(img, x0 + c, y0 + r, col)


def _foamy_fill(img, rect, mat, face, rng):
    """Foam: white, in large soft clumps, with ragged alpha-0 gaps."""
    x0, y0, w, h = rect
    for c in range(w):
        for r in range(h):
            if face == "down":
                col = grey(214) if (c // 2 + r) % 2 else grey(170)
            elif (c // 2 * 3 + r // 2 * 5) % 7 == 0:
                col = CLEAR
            elif (c // 2 + r // 2) % 3 == 0:
                col = grey(214)
            else:
                col = grey(255)
            put(img, x0 + c, y0 + r, col)


def _fall_fill(img, rect, mat, face, rng):
    """A finger of foam falling from the lip: broken white columns."""
    x0, y0, w, h = rect
    for c in range(w):
        for r in range(h):
            col = grey(255) if (c // 2) % 2 == 0 else grey(214)
            if (r * 3 + c * 5) % 7 == 6:
                col = CLEAR
            if face == "down":
                col = grey(214)
            put(img, x0 + c, y0 + r, col)


def _cubes():
    return [
        # five low steps up from the sea behind, then the front wall of the wave
        cube("b1", (-16, 0, 13), (32, 2, 16), "ramp", fill=_swell_fill, **G),
        cube("b2", (-16, 0, 11), (32, 4, 14), "ramp", fill=_swell_fill, **G),
        cube("b3", (-16, 2, 9), (32, 7, 12), "ramp", fill=_swell_fill, **G),
        cube("b4", (-16, 4, 7), (32, 9, 10), "ramp", fill=_swell_fill, share="b3", **G),
        cube("b5", (-16, 7, 5), (32, 12, 8), "ramp", fill=_swell_fill, share="b3", **G),
        cube("wall", (-16, 0, 2), (32, 13, 7), "ramp_dim", fill=_hollow_fill,
             origin=[8, 0, 4.5], rot=(9, 0, 0), **G),
        # the crest, in three sections: the middle one higher and further forward,
        # all leaning forward over the hollow
        cube("crest_w", (-16, 10, 4), (-1, 16, 8), "ramp", fill=_crest_fill,
             origin=[-8.5, 10, 4], rot=(-10, 0, 0), **G),
        cube("crest_m", (-1, 10, 2), (17, 20, 6), "ramp", fill=_crest_fill,
             origin=[8, 10, 2], rot=(-10, 0, 0), **G),
        cube("crest_e", (17, 10, 5), (32, 17, 9), "ramp", fill=_crest_fill,
             origin=[24.5, 10, 5], rot=(-10, 0, 0), **G),
        # the lip: two pieces a section, the outer one turned further over
        cube("lip1_w", (-16, 14, -1), (-1, 16, 4), "ramp", fill=_lip_fill,
             origin=[-8.5, 15, 4], rot=(-45, 0, 0), **G),
        cube("lip1_m", (-1, 18, -3), (17, 20, 2), "ramp", fill=_lip_fill,
             origin=[8, 19, 2], rot=(-45, 0, 0), **G),
        cube("lip1_e", (17, 15, 0), (32, 17, 5), "ramp", fill=_lip_fill,
             origin=[24.5, 16, 5], rot=(-40, 0, 0), share="lip1_w", mirror=True, **G),
        cube("lip2_w", (-16, 13, -5), (-1, 15, 0), "ramp", fill=_lip_fill,
             origin=[-8.5, 14, 0], rot=(-75, 0, 0), **G),
        cube("lip2_m", (-1, 17, -7), (17, 19, -2), "ramp", fill=_lip_fill,
             origin=[8, 18, -2], rot=(-75, 0, 0), **G),
        cube("lip2_e", (17, 14, -4), (32, 16, 1), "ramp", fill=_lip_fill,
             origin=[24.5, 15, 1], rot=(-70, 0, 0), share="lip2_w", mirror=True, **G),
        # foam on the outside of the curl
        cube("foam_w", (-16, 12, -8), (-1, 14, -4), "ramp_core", fill=_foamy_fill,
             origin=[-8.5, 13, -4], rot=(-70, 0, 0), **G),
        cube("foam_m", (-1, 16, -10), (17, 18, -6), "ramp_core", fill=_foamy_fill,
             origin=[8, 17, -6], rot=(-75, 0, 0), **G),
        cube("foam_e", (17, 13, -7), (32, 15, -3), "ramp_core", fill=_foamy_fill,
             origin=[24.5, 14, -3], rot=(-65, 0, 0), share="foam_w", mirror=True, **G),
        # foam fingers falling from the lip (frame 1 only)
        cube("fall1", (-12, 4, -2), (-9, 13, 0), "ramp_core", fill=_fall_fill, **G),
        cube("fall2", (-2, 2, -4), (1, 12, -2), "ramp_core", fill=_fall_fill, **G),
        cube("fall3", (8, 5, -5), (11, 15, -3), "ramp_core", fill=_fall_fill, share="fall2", **G),
        cube("fall4", (20, 6, -2), (23, 15, 0), "ramp_core", fill=_fall_fill, share="fall1", **G),
        # spray thrown ahead (frame 2 only)
        cube("sp1", (-14, 1, -9), (-10, 4, -5), "ramp_core", fill=_foamy_fill, **G),
        cube("sp2", (-4, 5, -12), (-1, 7, -9), "ramp_core", fill=_foamy_fill, **G),
        cube("sp3", (3, 2, -10), (7, 5, -6), "ramp_core", fill=_foamy_fill, share="sp1", **G),
        cube("sp4", (10, 6, -14), (13, 8, -11), "ramp_core", fill=_foamy_fill, share="sp2", **G),
        cube("sp5", (17, 1, -8), (21, 4, -4), "ramp_core", fill=_foamy_fill, share="sp1", **G),
        cube("sp6", (26, 4, -11), (29, 6, -8), "ramp_core", fill=_foamy_fill, share="sp2", **G),
    ]


_SPRAY = ("sp1", "sp2", "sp3", "sp4", "sp5", "sp6")
_FALLS = ("fall1", "fall2", "fall3", "fall4")

# frame 0: rising -- the crest upright and lower, the lip barely leaning, little foam
_RISING = {
    "crest_w": dict(to=[-1, 13, 8], rot=(0, 0, 0)),
    "crest_m": dict(to=[17, 15, 6], rot=(0, 0, 0)),
    "crest_e": dict(to=[32, 14, 9], rot=(0, 0, 0)),
    "lip1_w": dict(move=(0, -3, 2), rot=(-5, 0, 0)),
    "lip1_m": dict(move=(0, -4.5, 3), rot=(-5, 0, 0)),
    "lip1_e": dict(move=(0, -2.5, 2), rot=(-5, 0, 0)),
    "lip2_w": dict(hide=True), "lip2_m": dict(hide=True), "lip2_e": dict(hide=True),
    "foam_w": dict(hide=True), "foam_e": dict(hide=True),
    "foam_m": dict(frm=[-1, 15, 1], to=[17, 17, 5], rot=(0, 0, 0)),
}
_RISING.update({name: dict(hide=True) for name in _FALLS + _SPRAY})

# frame 1: full -- as written, but the spray is not yet thrown
_FULL = {name: dict(hide=True) for name in _SPRAY}

# frame 2: breaking -- the lip fallen forward and down, the foam plunging, spray ahead
_BREAKING = {
    "lip1_w": dict(rot=(-80, 0, 0), move=(0, -2, -1)),
    "lip1_m": dict(rot=(-85, 0, 0), move=(0, -2, -1)),
    "lip1_e": dict(rot=(-75, 0, 0), move=(0, -2, -1)),
    "lip2_w": dict(rot=(-115, 0, 0), move=(0, -6, -2)),
    "lip2_m": dict(rot=(-120, 0, 0), move=(0, -6.5, -2)),
    "lip2_e": dict(rot=(-110, 0, 0), move=(0, -5.5, -2)),
    "foam_w": dict(rot=(-130, 0, 0), move=(0, -8, -3)),
    "foam_m": dict(rot=(-135, 0, 0), move=(0, -8.5, -3)),
    "foam_e": dict(rot=(-125, 0, 0), move=(0, -7.5, -3)),
}
_BREAKING.update({name: dict(hide=True) for name in _FALLS})

MODELS = {"wave": dict(tex=(256, 64), palette="water", cubes=_cubes(),
                       frames=[_RISING, _FULL, _BREAKING])}
