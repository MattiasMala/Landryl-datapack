"""The dome of light of Sanctuary: half a sphere of see-through gold over the circle.

A ramp model in the gold palette, every cube aglow and unshaded. It stands on y 0 around
(8, 8): three rings of eight flat panels, each a chord of the sphere, and a small flat cap
on top. A panel is a plane with no thickness whose two faces are both drawn, so the shell is
seen from outside and from inside alike; its texture is mostly see-through (the ground, the
allies and the enemies inside stay visible), with a lit rim that draws the shell's lines.
26.5 units across (R twice) and 12.99 tall: at DOME_SIZE 3.0 of the sanctuary it is 4.97
blocks wide, as wide as the circle, and about half as tall.

A cube is a rectangle, and the shell is made of trapezoids: a panel is as wide as the
octagon of the shell at its foot, and the octagon is smaller at its top. So the paint of a
panel is a trapezoid (panel_fill) and the rest of the rectangle is left clear: a panel ends
where its two neighbours begin, with neither a hole nor a corner that sticks out. The cap is
painted as the octagon the last ring leaves open (cap_fill).

The sides of every cube are whole units, at places that are eighths of a unit: a texture
pixel is then a unit of the panel, and the box UV of Blockbench, which rounds a side down,
agrees with the one of the kit, which rounds it up (art/models/dome.bbmodel shows the paint
where the game does). The rings are as long as the chords say (CHORDS), so each ends on the
circle the next one starts from.
"""
import math

from things.kit import cube, grey, put

R = 13.25  # units from the axis to the foot of the shell: 26.5 across the base
CHORDS = (7, 6, 5)  # how long a panel of each ring is, from the foot up: whole units
SIDES = 8  # panels in a ring: an octagon

PANE = grey(170, 105)  # the body of a panel: the main grey, mostly see-through
RIM = grey(214, 165)  # one lit pixel all round a panel
SEAM = 0.25  # pixels a panel is painted past its edge, so that two neighbours leave no hole


def _rings():
    """(low, high), in degrees, of the latitudes each ring covers: a panel CHORDS long is the
    chord of that much of the sphere."""
    made, low = [], 0.0
    for chord in CHORDS:
        high = low + 2 * math.degrees(math.asin(chord / (2 * R)))
        made.append((low, high))
        low = high
    return tuple(made)


RINGS = _rings()
OPEN = R * math.cos(math.radians(RINGS[-1][1]))  # from the axis to a side of the octagon the last ring leaves open
TOP = R * math.sin(math.radians(RINGS[-1][1]))  # where the shell ends: the dome's height


def _eighth(value):
    """The nearest eighth of a unit: a place written so can be added to and taken from
    without a rounding error, and a side that is whole stays whole."""
    return round(value * 8) / 8


def _paint(img, rect, inside):
    """The pixels of a face that `inside(dx, dy)` keeps (dx, dy: from the middle of the face
    to the middle of the pixel): a faint pane of light, lit where it ends."""
    x0, y0, w, h = rect
    kept = {(xx, yy) for yy in range(h) for xx in range(w) if inside(xx + 0.5 - w / 2, yy + 0.5 - h / 2)}
    for xx, yy in kept:
        edge = any(beside not in kept for beside in ((xx - 1, yy), (xx + 1, yy), (xx, yy - 1), (xx, yy + 1)))
        put(img, x0 + xx, y0 + yy, RIM if edge else PANE)


def panel_fill(foot, top):
    """The paint of a panel of a ring: a trapezoid, `foot` wide at the foot of the face and
    `top` wide at its top (the sides of the octagon of the shell at the two heights)."""
    def fill(img, rect, mat, face, rng):
        x0, y0, w, h = rect
        if w and h:
            # dy runs from the top of the face (-h / 2) to its foot (h / 2)
            _paint(img, rect, lambda dx, dy: abs(dx) <= (top + (foot - top) * (dy / h + 0.5)) / 2 + SEAM)
    return fill


def cap_fill(img, rect, mat, face, rng):
    """The paint of the cap: the octagon the last ring leaves open, OPEN from the middle to
    each of its sides."""
    x0, y0, w, h = rect
    if w and h:
        _paint(img, rect, lambda dx, dy: max(abs(dx), abs(dy)) <= OPEN + SEAM and abs(dx) + abs(dy) <= OPEN * math.sqrt(2) + SEAM)


def _pane(name, frm, to, fill, origin=None, rot=None, faces=("north", "south"), **more):
    return cube(name, frm, to, "ramp", fill=fill, faces=faces, origin=origin, rot=rot,
                glow=15, shade=False, **more)


def _side(latitude):
    """How long a side of the octagon of the shell is at a latitude."""
    return 2 * R * math.cos(math.radians(latitude)) * math.tan(math.radians(180 / SIDES))


def _panels():
    """The rings of the shell. A panel is laid upright at its place on the octagon of its
    ring, then leans in by its mid-latitude (about x) and turns to its side (about y), both
    around the centre of its bottom edge: its bottom edge stays on the circle of its ring's
    lower latitude, its top edge lands on the circle of the upper one."""
    made = []
    for index, (low, high) in enumerate(RINGS):
        mid = (low + high) / 2
        foot = R * math.cos(math.radians(low))
        base = _eighth(R * math.sin(math.radians(low)))
        wide = math.ceil(_side(low))
        fill = panel_fill(_side(low), _side(high))
        for side in range(SIDES):
            theta = side * 360 // SIDES
            left = _eighth(8 + foot * math.sin(math.radians(theta)) - wide / 2)
            pz = _eighth(8 - foot * math.cos(math.radians(theta)))
            more = {} if side == 0 else dict(share=f"ring{index}_0")
            made.append(_pane(f"ring{index}_{side}", (left, base, pz), (left + wide, base + CHORDS[index], pz), fill,
                              origin=(left + wide / 2, base, pz), rot=(round(mid, 3), -theta, 0.0), **more))
    return made


CAP = math.ceil(2 * OPEN) / 2  # half the width of the cube of the cap: a whole side
LID = _eighth(TOP)

MODELS = {
    "dome": dict(
        tex=(64, 32),
        palette="gold",
        cubes=[
            *_panels(),
            _pane("cap", (8 - CAP, LID, 8 - CAP), (8 + CAP, LID, 8 + CAP), cap_fill, faces=("up", "down")),
        ]),
}
