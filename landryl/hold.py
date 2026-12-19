"""The weapon model an attack display shows (weapons:move/*, docs/combat).

An attack is shown by an item display that follows the player (landryl/moves.py). So that one
animation works for every weapon, the display shows its own copy of the weapon model,
assets/weapons/models/hold/<id>.json, whose display "head" transform puts the weapon in one
standard position, the weapon space (blocks):
    the grip at the origin, the weapon along +Y (tip up), its leading side towards +Z (the
    cutting edge of a blade, the wood of a bow), its flat sides towards -X and +X, scaled to
    the length of its category (HOLD).
Grip, axis and sides are measured on the model as its "gui" transform shows it in a slot:
handle at the bottom left, tip at the top right, leading side at the top left (how the sprites
of the pack and the vanilla tools are drawn). The axis is the diagonal of the slot when the
model is longest about that way (a head on one side must not tilt the shaft) or has no long
side; otherwise it is the direction the model is longest in.

The game draws the item of a display as  Ry(180) · T · Rxyz · S · (v - 0.5)  (ItemDisplayRenderer,
ItemTransform), so the head transform is  Rxyz = Ry(180) · M,  T = -s · Rxyz · grip,  S = s,
with M the rotation model → weapon space.
"""

import itertools
import math
from typing import Any, NamedTuple

from PIL import Image, ImageDraw

from .item_icon import Matrix, ResourcePack, Vector, _apply, _element_transform, _gui_transform, _mul, _resolve, _rotation

__all__ = ["HOLD", "Hold", "HoldModel", "hold_model", "PULL_STAGES", "CUTOUT", "pull_models", "hold_preview"]


class Hold(NamedTuple):
    length: float  # of the whole weapon, blocks
    grip: float  # where the hand holds it: share of the length, from the handle end
    back: bool = False  # the hand is on the leading side (the wood of a bow), not on the axis


# to tune
HOLD = {
    "acies": Hold(0.8, 0.14),
    "gladius": Hold(1.45, 0.12),
    "gravis": Hold(1.95, 0.16),
    "hasta": Hold(2.3, 0.28),
    "telum": Hold(1.35, 0.5, back=True),
    "focus": Hold(1.5, 0.3),
}
GRIP_BAND = 0.12  # share of the length around the grip that tells where the handle is, across the axis
ROUND = 0.6  # a model at least this wide for its length has no axis of its own: the slot diagonal is used
SNAP = 12  # degrees: a model longest within this angle of the slot diagonal lies on the diagonal
SAMPLES = 4  # points per side taken inside each element of a 3D model
PULL_STAGES = 3  # models <model>_pulling_0..2 of a bow, shown while the string is drawn
CUTOUT = 26  # alpha under which the game does not draw a pixel of an item


def dot(a: Vector, b: Vector) -> float:
    return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]


def cross(a: Vector, b: Vector) -> Vector:
    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


def sub(a: Vector, b: Vector) -> Vector:
    return (a[0] - b[0], a[1] - b[1], a[2] - b[2])


def add(a: Vector, b: Vector) -> Vector:
    return (a[0] + b[0], a[1] + b[1], a[2] + b[2])


def scaled(a: Vector, factor: float) -> Vector:
    return (a[0] * factor, a[1] * factor, a[2] * factor)


def _unit(a: Vector) -> Vector:
    return scaled(a, 1 / math.sqrt(dot(a, a)))


class HoldModel(NamedTuple):
    display: dict[str, list[float]]  # the display "head" transform of the hold model
    matrix: Matrix  # rotation: model → weapon space
    scale: float
    grip: Vector  # in the model, block units from its centre

    def place(self, point: Vector) -> Vector:
        """A point of the model (model units, 0-16) in the weapon space."""
        centred = (point[0] / 16 - 0.5, point[1] / 16 - 0.5, point[2] / 16 - 0.5)
        return scaled(_apply(self.matrix, sub(centred, self.grip)), self.scale)


def _samples(pack: ResourcePack, model: dict[str, Any]) -> tuple[list[tuple[Vector, float]], list[Vector]]:
    """Points spread over the model with their weight, and its corners (block units from the centre)."""
    samples: list[tuple[Vector, float]] = []
    corners: list[Vector] = []
    if model.get("builtin") == "builtin/generated":
        for layer in sorted((k for k in model["textures"] if k.startswith("layer")), key=lambda k: int(k[5:])):
            texture = pack.texture(_resolve(model["textures"], f"#{layer}"))
            pixels = texture.load()
            width, height = texture.size
            for y in range(height):
                for x in range(width):
                    if pixels[x, y][3] < CUTOUT:
                        continue
                    samples.append((((x + 0.5) / width - 0.5, 0.5 - (y + 0.5) / height, 0.0), 1.0))
                    corners += [((x + i) / width - 0.5, 0.5 - (y + j) / height, 0.0) for i in (0, 1) for j in (0, 1)]
        return samples, corners
    steps = [(i + 0.5) / SAMPLES for i in range(SAMPLES)]
    for element in model["elements"]:
        low, high = element["from"], element["to"]
        turn = _element_transform(element)
        size = [max(0.25, high[i] - low[i]) for i in range(3)]
        weight = size[0] * size[1] * size[2] / SAMPLES ** 3
        for shares in itertools.product(steps, repeat=3):
            point = turn(tuple(low[i] + shares[i] * (high[i] - low[i]) for i in range(3)))
            samples.append((tuple(v / 16 - 0.5 for v in point), weight))
        for ends in itertools.product((0, 1), repeat=3):
            point = turn(tuple((low, high)[ends[i]][i] for i in range(3)))
            corners.append(tuple(v / 16 - 0.5 for v in point))
    return samples, corners


def _eigen(matrix: Matrix) -> list[tuple[float, Vector]]:
    """Eigenvalues and unit eigenvectors of a symmetric 3×3 matrix, largest first (Jacobi rotations)."""
    a = [list(row) for row in matrix]
    v = [[1.0, 0.0, 0.0], [0.0, 1.0, 0.0], [0.0, 0.0, 1.0]]
    for _ in range(64):
        p, q = max(((0, 1), (0, 2), (1, 2)), key=lambda pair: abs(a[pair[0]][pair[1]]))
        if abs(a[p][q]) < 1e-15:
            break
        angle = 0.5 * math.atan2(2 * a[p][q], a[q][q] - a[p][p])
        c, s = math.cos(angle), math.sin(angle)
        for k in range(3):
            a[k][p], a[k][q] = c * a[k][p] - s * a[k][q], s * a[k][p] + c * a[k][q]
        for k in range(3):
            a[p][k], a[q][k] = c * a[p][k] - s * a[q][k], s * a[p][k] + c * a[q][k]
        for k in range(3):
            v[k][p], v[k][q] = c * v[k][p] - s * v[k][q], s * v[k][p] + c * v[k][q]
    return sorted(((a[i][i], (v[0][i], v[1][i], v[2][i])) for i in range(3)), reverse=True)


def _mean(points: list[tuple[Vector, float]]) -> Vector:
    total = sum(weight for _, weight in points)
    return tuple(sum(point[i] * weight for point, weight in points) / total for i in range(3))


def _euler(m: Matrix) -> list[float]:
    """Angles (degrees) of Rx · Ry · Rz = m, the rotation of a display transform."""
    y = math.asin(max(-1.0, min(1.0, m[0][2])))
    if abs(m[0][2]) < 0.999999:
        x, z = math.atan2(-m[1][2], m[2][2]), math.atan2(-m[0][1], m[0][0])
    else:  # the X and Z turns are around the same axis
        x, z = math.atan2(m[2][1], m[1][1]), 0.0
    return [math.degrees(x), math.degrees(y), math.degrees(z)]


def hold_model(pack: ResourcePack, model_id: str, category: str) -> HoldModel:
    """Measures the model and returns the head transform that puts it in the weapon space."""
    model = pack.model(model_id)
    hold = HOLD[category]
    samples, corners = _samples(pack, model)
    if not samples:
        raise ValueError("the model has nothing to draw")
    _, slot = _gui_transform(model["display"])
    centre = _mean(samples)
    total = sum(weight for _, weight in samples)
    spread = [[sum((p[i] - centre[i]) * (p[j] - centre[j]) * w for p, w in samples) / total for j in range(3)] for i in range(3)]
    (first, axis), (second, _), _ = _eigen(spread)
    back_to_model = [[slot[j][i] for j in range(3)] for i in range(3)]
    diagonal = _apply(back_to_model, (math.sqrt(0.5), math.sqrt(0.5), 0.0))
    if first <= 0 or second / first > ROUND or abs(dot(axis, diagonal)) > math.cos(math.radians(SNAP)):
        axis = diagonal
    seen = _apply(slot, axis)
    if seen[1] < -1e-6 or (abs(seen[1]) <= 1e-6 and seen[0] < 0):
        axis = scaled(axis, -1)  # tip up, as seen in the slot
    front = _apply(back_to_model, (0.0, 0.0, 1.0))  # the side of the model the slot shows
    side = sub(front, scaled(axis, dot(front, axis)))
    if dot(side, side) < 1e-9:
        side = cross(axis, (1.0, 0.0, 0.0) if abs(axis[0]) < 0.9 else (0.0, 1.0, 0.0))
    side = _unit(side)
    edge = cross(side, axis)
    matrix = [list(side), list(axis), list(edge)]

    along = [dot(sub(corner, centre), axis) for corner in corners]
    length = max(along) - min(along)
    scale = min(4.0, hold.length / length)
    at = min(along) + hold.grip * length
    band = [(p, w) for p, w in samples if abs(dot(sub(p, centre), axis) - at) <= GRIP_BAND * length] or samples
    held = _mean(band)
    if hold.back:
        held = _mean([(p, w) for p, w in band if dot(sub(p, held), edge) >= 0])
    off = sub(held, centre)
    grip = add(centre, add(scaled(axis, at), add(scaled(edge, dot(off, edge)), scaled(side, dot(off, side)))))

    turn = _mul(_rotation("y", 180), matrix)
    display = {
        "rotation": [round(angle, 3) for angle in _euler(turn)],
        "translation": [round(max(-80.0, min(80.0, -scale * 16 * value)), 4) for value in _apply(turn, grip)],
        "scale": [round(scale, 4)] * 3,
    }
    return HoldModel(display, matrix, scale, grip)


def pull_models(pack: ResourcePack, model_id: str) -> list[str]:
    """The models of a bow with its string drawn (<model>_pulling_0, _1, _2), when the pack has all of them."""
    namespace, _, path = model_id.rpartition(":")
    names = [f"{model_id}_pulling_{stage}" for stage in range(PULL_STAGES)]
    found = all(pack.read(f"assets/{namespace or 'minecraft'}/models/{path}_pulling_{stage}.json") is not None for stage in range(PULL_STAGES))
    return names if found else []


# ------------------------------------------------------------------ preview
P_CELL = (150, 260)  # one view of one model
P_ZOOM = 90  # pixels per block
P_COLUMNS = 4  # models per row
P_BACKGROUND, P_GUIDE, P_TEXT, P_GRIP = (30, 30, 36, 255), (90, 90, 100, 255), (230, 230, 236, 255), (255, 70, 70, 255)
P_VIEWS = (("side", 2, (240, 220, 120, 255)), ("front", 0, (140, 200, 255, 255)))  # name, weapon space axis drawn to the right, colour


def hold_preview(pack: ResourcePack, entries: list[tuple[str, str, str]]) -> Image.Image:
    """A sheet with each model (name, category, model id) in the weapon space: from the side
    (the leading side to the right) and from the front (a flat side), the grip at the ring, the
    length of the category as a bar."""
    rows = max(1, (len(entries) + P_COLUMNS - 1) // P_COLUMNS)
    image = Image.new("RGBA", (P_CELL[0] * 2 * P_COLUMNS, P_CELL[1] * rows), P_BACKGROUND)
    draw = ImageDraw.Draw(image)
    for index, (name, category, model_id) in enumerate(entries):
        held = hold_model(pack, model_id, category)
        samples, _ = _samples(pack, pack.model(model_id))
        left, top = (index % P_COLUMNS) * P_CELL[0] * 2, (index // P_COLUMNS) * P_CELL[1]
        length = HOLD[category].length * P_ZOOM
        below = HOLD[category].grip * length
        for view, (label, axis, colour) in enumerate(P_VIEWS):
            cx, cy = left + view * P_CELL[0] + P_CELL[0] // 2, top + P_CELL[1] - 70
            draw.line((cx - 55, cy, cx + 55, cy), fill=P_GUIDE)
            draw.line((cx - 60, cy + below, cx - 60, cy + below - length), fill=P_GUIDE, width=3)
            for point, _ in samples:
                placed = held.place(tuple((value + 0.5) * 16 for value in point))
                x, y = cx + placed[axis] * P_ZOOM, cy - placed[1] * P_ZOOM
                draw.rectangle((x - 1.5, y - 1.5, x + 1.5, y + 1.5), fill=colour)
            draw.ellipse((cx - 4, cy - 4, cx + 4, cy + 4), outline=P_GRIP, width=2)
            draw.text((left + view * P_CELL[0] + 4, top + P_CELL[1] - 16), label, fill=P_GUIDE)
        draw.text((left + 4, top + 4), f"{name} ({category})", fill=P_TEXT)
        draw.text((left + 4, top + 16), f"x{held.scale:.2f}  {model_id.rpartition('/')[2]}", fill=P_GUIDE)
    return image
