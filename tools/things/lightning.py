"""The thrown bolt of Storm Lance (model `lightning`): a jagged lance of light flying
towards -z around the axis x 8, y 8, its bright star head at z -16 and its tail at z 30.
A ramp model (the task gives it the water palette); every cube glows and casts no shade.

Each frame is a different bolt between the same two ends: seven or eight thin segments
joined end to end, each turned away from the last, never further than about 5 units from
the axis, about 2 thick at the head and 1 at the tail, with two or three short forks.
The head (a white cube and an eight-pointed star of two crossed planes) is shared by all
frames; swapping the frames makes the bolt crackle."""
import math

from things.kit import CLEAR, clear_fill, cube, grey, put, rect_fill

# each bolt runs from the tail (z 30) to the head (z -13); x and y stay within 8 +- 5
BOLTS = (
    ((8, 8, 30), (11, 6, 23), (5, 10, 17), (10, 12, 10), (6, 5, 4), (11, 9, -3), (5, 7, -8), (8, 8, -13)),
    ((8, 8, 30), (5, 10, 24), (10, 5, 18), (4, 8, 12), (9, 12, 5), (5, 6, -1), (11, 10, -7), (8, 8, -13)),
    ((8, 8, 30), (12, 6, 24), (7, 11, 19), (12, 8, 13), (6, 4, 8), (10, 10, 2), (4, 7, -4), (9, 11, -9), (8, 8, -13)),
)
# the forks of each bolt: (the point they leave, their tip)
FORKS = (
    ((2, (0, 13, 13)), (4, (1, 2, 0)), (5, (15, 13, -8))),
    ((1, (0, 14, 20)), (3, (-1, 12, 8)), (5, (0, 2, -5))),
    ((3, (17, 11, 10)), (5, (5, 15, -2)), (6, (-1, 3, -8))),
)


def _bolt_paint(img, R, rng):
    """A segment: a white core with a ramp skin on the long sides where it is thick."""
    def tone(k, n):
        if n <= 2:
            return grey(255) if k == 0 or n == 1 else grey(214)
        return grey(170) if k == 0 or k == n - 1 else grey(255)

    for face in ("east", "west"):
        x0, y0, w, h = R[face]
        for r in range(h):
            for c in range(w):
                put(img, x0 + c, y0 + r, tone(r, h))
    for face in ("up", "down"):
        x0, y0, w, h = R[face]
        for r in range(h):
            for c in range(w):
                put(img, x0 + c, y0 + r, tone(c, w))
    for face in ("north", "south"):
        x0, y0, w, h = R[face]
        rect_fill(img, x0, y0, w, h, grey(255))


def _seg(name, a, b, t):
    """A thin box from a to b: laid along -z from a, then pitched and yawed onto the line."""
    dx, dy, dz = (b[i] - a[i] for i in range(3))
    length = math.sqrt(dx * dx + dy * dy + dz * dz)
    pitch = math.degrees(math.asin(dy / length))
    yaw = math.degrees(math.atan2(-dx, -dz))
    return cube(name, (a[0] - t / 2, a[1] - t / 2, a[2] - length), (a[0] + t / 2, a[1] + t / 2, a[2]),
                "ramp_core", origin=[a[0], a[1], a[2]], rot=(round(pitch, 2), round(yaw, 2), 0),
                glow=15, shade=False, fill=clear_fill, paint=_bolt_paint)


def _star_paint(img, R, rng):
    """A four-pointed star on both sides of a crossed plane."""
    for face in ("north", "south"):
        x0, y0, w, h = R[face]
        for r in range(h):
            for c in range(w):
                dc, dr = abs(c - 3.5), abs(r - 3.5)
                if dc + dr <= 1.5:
                    col = grey(255)
                elif (dc <= 0.5 or dr <= 0.5) and dc + dr <= 3.5:
                    col = grey(214)
                else:
                    col = CLEAR
                put(img, x0 + c, y0 + r, col)


def _head_fill(img, rect, mat, face, rng):
    rect_fill(img, *rect[:2], rect[2], rect[3], grey(255))


def _build():
    fx = dict(glow=15, shade=False)
    cubes = [
        cube("head", (6.5, 6.5, -16), (9.5, 9.5, -13), "ramp_core", fill=_head_fill, **fx),
        cube("star_a", (4, 4, -14.5), (12, 12, -14.5), "ramp_core", faces=("north", "south"),
             fill=clear_fill, paint=_star_paint, **fx),
        cube("star_b", (4, 4, -14.5), (12, 12, -14.5), "ramp_core", faces=("north", "south"),
             fill=clear_fill, share="star_a", origin=[8, 8, -14.5], rot=(0, 0, 45), **fx),
    ]
    frames = [{}, {}, {}]
    for f, pts in enumerate(BOLTS):
        names = []
        last = len(pts) - 2
        for i in range(len(pts) - 1):
            t = 1.0 + 1.3 * i / last  # thin at the tail, thick at the head
            name = f"b{f}s{i}"
            cubes.append(_seg(name, pts[i], pts[i + 1], t))
            names.append(name)
        for j, (at, tip) in enumerate(FORKS[f]):
            name = f"b{f}k{j}"
            cubes.append(_seg(name, pts[at], tip, 1.0))
            names.append(name)
        for g in range(3):
            if g != f:
                for name in names:
                    frames[g][name] = dict(hide=True)
    return cubes, frames


_CUBES, _FRAMES = _build()

MODELS = {"lightning": dict(tex=(128, 128), palette="water", cubes=_CUBES, frames=_FRAMES)}
