"""A miniature black hole (Arcane Orb): a slow orb that drags enemies to it.

A coloured model, centred at (8, 8, 8). A pure black sphere about 9 across made of three
crossed boxes, a thin bright photon ring tight around it (near white with a lavender edge),
and a wide flat accretion disc about 22 across lying level in the x-z plane: rings of arcane
purple, lavender and near white, brighter towards the hole, cut by spiral gaps and bright
streaks so that it looks like it turns. The game turns the model around the vertical and
tilts it.

Frames: four discs, each with its spiral streaks turned a quarter of the way to the next
arm, shown one a frame; the sphere and the ring stay.
"""
import math

from things.kit import CLEAR, cube, rect_fill

BH_BLACK = (0, 0, 0, 255)
BH_DEEP = (42, 26, 94, 150)    # 2A1A5E, the faint outer edge
BH_PURPLE = (110, 72, 216, 205)  # 6E48D8
BH_LAVENDER = (180, 140, 248, 235)  # B48CF8
BH_WHITE = (242, 232, 255, 255)  # F2E8FF
BH_RING = (250, 244, 255, 255)

# from the hole out: (outer radius, colour, the brighter colour of a streak)
BH_BANDS = ((7.0, BH_WHITE, BH_WHITE), (8.8, BH_LAVENDER, BH_WHITE),
            (10.6, BH_PURPLE, BH_LAVENDER), (11.0, BH_DEEP, BH_PURPLE))
BH_HOLE = 6.0
BH_ARMS = 3


def black_fill(img, rect, mat, face, rng):
    """Pure black, every face."""
    x0, y0, w, h = rect
    rect_fill(img, x0, y0, w, h, BH_BLACK)


def ring_paint(img, R, rng):
    """The photon ring: near white with a lavender outer edge on the up and down faces, and
    a short white dash where it touches the middle of each side face, so it reads edge-on."""
    for face in ("up", "down"):
        x0, y0, w, d = R[face]
        for yy in range(d):
            for xx in range(w):
                r = math.hypot(xx + 0.5 - w / 2, yy + 0.5 - d / 2)
                if 4.5 <= r <= 5.75:
                    img.putpixel((x0 + xx, y0 + yy), BH_LAVENDER if r > 5.2 else BH_RING)
    for face in ("north", "east", "south", "west"):
        x0, y0, w, h = R[face]
        rect_fill(img, x0 + w // 2 - 2, y0, 4, h, BH_RING)


def disc_paint(phase):
    """The accretion disc, its spiral streaks turned on by `phase` (0..1 of an arm gap):
    colour bands by radius, spiral gaps cut clear, a brighter streak along each arm's edge.
    The side faces get a faint dark line where the disc meets its box edge-on."""
    def paint(img, R, rng):
        for face in ("up", "down"):
            x0, y0, w, d = R[face]
            for yy in range(d):
                for xx in range(w):
                    dx, dz = xx + 0.5 - w / 2, yy + 0.5 - d / 2
                    r = math.hypot(dx, dz)
                    if r < BH_HOLE or r >= BH_BANDS[-1][0]:
                        continue
                    for outer, colour, bright in BH_BANDS:
                        if r < outer:
                            break
                    arm = (math.atan2(dz, dx) / (2 * math.pi) * BH_ARMS + r * 0.16 + phase) % 1.0
                    if arm < 0.22 or (colour is BH_DEEP and arm > 0.75):
                        continue  # a gap between the arms
                    img.putpixel((x0 + xx, y0 + yy), bright if arm < 0.4 else colour)
        for face in ("north", "east", "south", "west"):
            x0, y0, w, h = R[face]
            rect_fill(img, x0 + w // 2 - 7, y0, 14, h, BH_PURPLE)
            rect_fill(img, x0 + w // 2 - 4, y0, 8, h, BH_LAVENDER)
    return paint


def clear_all(img, rect, mat, face, rng):
    x0, y0, w, h = rect
    rect_fill(img, x0, y0, w, h, CLEAR)


def _disc(index):
    return cube(f"disc_{index}", (-3, 7.7, -3), (19, 8.3, 19), "rock", fill=clear_all,
                paint=disc_paint(index / 4), glow=15, shade=False)


MODELS = {
    "black_hole": dict(
        tex=(128, 128),
        cubes=[
            _disc(0), _disc(1), _disc(2), _disc(3),
            # the sphere: three crossed boxes, pure black
            cube("orb_x", (3.5, 4.5, 4.5), (12.5, 11.5, 11.5), "rock", fill=black_fill, shade=False),
            cube("orb_y", (4.5, 3.5, 4.5), (11.5, 12.5, 11.5), "rock", fill=black_fill, shade=False),
            cube("orb_z", (4.5, 4.5, 3.5), (11.5, 11.5, 12.5), "rock", fill=black_fill, shade=False),
            # the photon ring, tight around the sphere
            cube("ring", (2.25, 7.5, 2.25), (13.75, 8.5, 13.75), "rock", fill=clear_all,
                 paint=ring_paint, glow=15, shade=False),
        ],
        frames=[
            {f"disc_{other}": {"hide": True} for other in range(4) if other != shown}
            for shown in range(4)
        ]),
}
