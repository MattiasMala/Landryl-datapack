"""The scythe of darkness of the Reap ability: a bent snath held at (8, 8, 8), a broad
crescent blade of light at its far end. The game scales it about twice and swings it from
the right to the left around the vertical through the hand."""
import math

from things.kit import carve, cube, flat_fill

# the hottest grey, for the cutting edge of the blade
GLOW = {"C": ("ramp_core", "light")}


def blade_segments():
    """The crescent: flat slabs chained heel to point in the x-z plane, each turned a few
    degrees more around y. The blade leaves the snath to the west, nearly 4 units wide at
    the heel, tapers to a sharp point that curves back towards +z, and its cutting edge
    runs along the inner (south) side of the curve."""
    lengths = (3.8, 3.6, 3.2, 2.8, 2.4)
    widths = (3.95, 3.15, 2.35, 1.65, 0.95)
    angles = (4, 14, 26, 40, 56)
    segments = []
    x, z = 7.0, -12.0  # the heel corner, on the cutting edge, at the end of the snath
    for i, (length, width, angle) in enumerate(zip(lengths, widths, angles)):
        cols, rows = math.ceil(length), math.ceil(width)
        spine_rows = (["M" * cols] if rows > 1 else []) + ["D" * cols] * (rows - 2)
        segments.append(cube(
            f"blade_{i}", (x - length, 7.6, z - width), (x, 8.4, z), "ramp",
            origin=[x, 8, z], rot=(0, angle, 0), glow=15, fill=flat_fill,
            paint=carve("ramp",
                        north=["D" * cols],
                        south=["C" * cols],
                        up=["C" * cols] + spine_rows,
                        down=["C" * cols] + spine_rows,
                        east=["M" * rows],
                        west=["X" * rows] if i == len(lengths) - 1 else ["S" * rows],
                        inlays=GLOW)))
        x -= length * math.cos(math.radians(angle))
        z += length * math.sin(math.radians(angle))
    return segments


MODELS = {
    "scythe": dict(
        tex=(64, 32), palette="shadow",
        cubes=[
            # the snath: straight through the hand, then bent a little towards the blade
            cube("snath_a", (7, 7, -3), (9, 9, 8), "ramp_dim", fill=flat_fill),
            cube("snath_b", (7, 7, -13), (9, 9, -3), "ramp_dim",
                 origin=[8, 8, -3], rot=(0, 8, 0), fill=flat_fill),
            # the hand of the reaper: a lighter wrap right on the pivot, a short grip behind it
            cube("wrap", (6.75, 6.75, 7.3), (9.25, 9.25, 8.6), "ramp", fill=flat_fill),
            cube("grip", (7, 7, 8.6), (9, 9, 11), "ramp_dim", fill=flat_fill,
                 paint=carve("ramp_dim", north=["DD", "DD"],
                             east=["DMD", "DSD"], west=["DMD", "DSD"],
                             up=["DD", "MM", "DD"], down=["DD", "MM", "DD"])),
            # the tang that holds the blade to the snath
            cube("tang", (6, 7.2, -13.3), (8.8, 8.8, -11.2), "ramp_dim", fill=flat_fill),
            *blade_segments(),
        ]),
}
