"""Item models of the resource pack: reading them, drawing them, the emblem of an item.

- `ResourcePack`: reads assets the way the game stacks them (overlays of pack.mcmeta, newest
  first, then the pack root, then the vanilla jar).
- `render_icon`: draws a model as the game draws it in an inventory slot (display "gui"
  transform, orthographic view from +Z), at `pixels` image pixels per slot pixel.
- `emblem_texture`: the emblem frame of the tooltip GUI with the upper half of the weapon inside.
The files written for each item are in landryl/assets.py.
"""

import json
import math
import zipfile
from pathlib import Path
from typing import Any

from PIL import Image, ImageChops

from .font import decode_png

__all__ = ["ResourcePack", "render_icon", "emblem_texture", "EMBLEM_ICON", "emblem_font", "item_model"]

EMBLEM_ICON = "\ue000"  # the only character of weapons:emblem/<id>


def emblem_font(weapon_id: str) -> str:
    return f"weapons:emblem/{weapon_id}"


def item_model(weapon_id: str) -> str:
    """Value of the minecraft:item_model component (assets/weapons/items/<id>.json)."""
    return f"weapons:{weapon_id}"


EMBLEM_PIXELS = 4  # texture pixels per GUI pixel of the emblem glyph
TIP_GAP = 1  # GUI pixels between the weapon tip and the top-right border
# on screen (y down): the weapon axis, bottom-left → top-right, and the direction across it
ALONG = (math.sqrt(0.5), -math.sqrt(0.5))
ACROSS = (math.sqrt(0.5), math.sqrt(0.5))

# corners of each face as seen from outside: top-left, top-right, bottom-right, bottom-left
# (x, y, z indexes: 0 = from, 1 = to), and the face normal
FACES: dict[str, tuple[tuple[tuple[int, int, int], ...], tuple[int, int, int]]] = {
    "north": (((1, 1, 0), (0, 1, 0), (0, 0, 0), (1, 0, 0)), (0, 0, -1)),
    "south": (((0, 1, 1), (1, 1, 1), (1, 0, 1), (0, 0, 1)), (0, 0, 1)),
    "west": (((0, 1, 0), (0, 1, 1), (0, 0, 1), (0, 0, 0)), (-1, 0, 0)),
    "east": (((1, 1, 1), (1, 1, 0), (1, 0, 0), (1, 0, 1)), (1, 0, 0)),
    "up": (((0, 1, 0), (1, 1, 0), (1, 1, 1), (0, 1, 1)), (0, 1, 0)),
    "down": (((0, 0, 1), (1, 0, 1), (1, 0, 0), (0, 0, 0)), (0, -1, 0)),
}

Matrix = list[list[float]]
Vector = tuple[float, float, float]


class ResourcePack:
    """Asset lookup of a resource pack folder with its overlays, on top of the vanilla jar."""

    def __init__(self, folder: Path, jar: Path):
        self.folder = Path(folder)
        meta = json.loads((self.folder / "pack.mcmeta").read_text(encoding="utf-8-sig"))
        overlays = [entry["directory"] for entry in meta.get("overlays", {}).get("entries", [])]
        # later overlays win over earlier ones, every overlay wins over the root
        self.roots = [self.folder / name for name in reversed(overlays)] + [self.folder]
        self.jar = zipfile.ZipFile(jar)
        self.jar_names = set(self.jar.namelist())

    def read(self, path: str) -> bytes | None:
        for root in self.roots:
            file = root / path
            if file.is_file():
                return file.read_bytes()
        return self.jar.read(path) if path in self.jar_names else None

    def model(self, resource: str) -> dict[str, Any]:
        """Model with its parents merged (textures, elements, display, gui_light)."""
        merged: dict[str, Any] = {"textures": {}, "display": {}}
        chain = []
        while resource:
            namespace, _, path = _split(resource)
            if path.startswith("builtin/"):
                chain.append({"builtin": path})
                break
            data = self.read(f"assets/{namespace}/models/{path}.json")
            if data is None:
                raise FileNotFoundError(f"Model not found: {namespace}:{path}")
            model = json.loads(data.decode("utf-8-sig"))
            chain.append(model)
            resource = model.get("parent")
        for model in reversed(chain):  # parents first, children override
            merged["textures"].update(model.get("textures", {}))
            merged["display"].update(model.get("display", {}))
            for key in ("elements", "builtin", "gui_light"):
                if key in model:
                    merged[key] = model[key]
        if merged.get("builtin") == "builtin/generated":
            # flat item: one quad per layer, facing the viewer
            layers = sorted((k for k in merged["textures"] if k.startswith("layer")), key=lambda k: int(k[5:]))
            merged["elements"] = [
                {"from": [0, 0, 7.5 + i * 0.01], "to": [16, 16, 7.5 + i * 0.01],
                 "faces": {"south": {"uv": [0, 0, 16, 16], "texture": f"#{layer}"}}}
                for i, layer in enumerate(layers)
            ]
        if "elements" not in merged:
            raise ValueError(f"Model {resource} has no elements (special or builtin models are not supported)")
        return merged

    def texture(self, resource: str) -> Image.Image:
        """First animation frame (the one shown first), RGBA."""
        namespace, _, path = _split(resource)
        data = self.read(f"assets/{namespace}/textures/{path}.png")
        if data is None:
            raise FileNotFoundError(f"Texture not found: {namespace}:{path}")
        image = decode_png(data).convert("RGBA")
        meta = self.read(f"assets/{namespace}/textures/{path}.png.mcmeta")
        if meta is None:
            return image
        animation = json.loads(meta.decode("utf-8-sig")).get("animation", {})
        width = animation.get("width", image.width)
        height = animation.get("height", min(image.width, image.height) if "width" not in animation else image.height)
        frames = animation.get("frames", [0])
        first = frames[0]["index"] if isinstance(frames[0], dict) else frames[0]
        columns = max(1, image.width // width)
        left, top = (first % columns) * width, (first // columns) * height
        return image.crop((left, top, left + width, top + height))


def _split(resource: str) -> tuple[str, str, str]:
    namespace, sep, path = resource.rpartition(":")
    return namespace or "minecraft", sep, path


def _rotation(axis: str, degrees: float) -> Matrix:
    c, s = math.cos(math.radians(degrees)), math.sin(math.radians(degrees))
    if axis == "x":
        return [[1, 0, 0], [0, c, -s], [0, s, c]]
    if axis == "y":
        return [[c, 0, s], [0, 1, 0], [-s, 0, c]]
    return [[c, -s, 0], [s, c, 0], [0, 0, 1]]


def _mul(a: Matrix, b: Matrix) -> Matrix:
    return [[sum(a[i][k] * b[k][j] for k in range(3)) for j in range(3)] for i in range(3)]


def _apply(m: Matrix, v: Vector) -> Vector:
    return (
        m[0][0] * v[0] + m[0][1] * v[1] + m[0][2] * v[2],
        m[1][0] * v[0] + m[1][1] * v[1] + m[1][2] * v[2],
        m[2][0] * v[0] + m[2][1] * v[1] + m[2][2] * v[2],
    )


def _element_transform(element: dict[str, Any]):
    """Element rotation around its origin (model units), with the optional rescale."""
    rotation = element.get("rotation")
    if not rotation or not rotation.get("angle"):
        return lambda p: p
    axis, angle = rotation["axis"], rotation["angle"]
    matrix = _rotation(axis, angle)
    origin = rotation.get("origin", [8, 8, 8])
    if rotation.get("rescale"):
        factor = 1 / math.cos(math.radians(abs(angle)))
        scale = [1.0 if a == axis else factor for a in "xyz"]
    else:
        scale = [1.0, 1.0, 1.0]

    def transform(p: Vector) -> Vector:
        moved = (p[0] - origin[0], p[1] - origin[1], p[2] - origin[2])
        turned = _apply(matrix, moved)
        return tuple(turned[i] * scale[i] + origin[i] for i in range(3))

    return transform


def _gui_transform(display: dict[str, Any]):
    """Display "gui" transform: model units → block units centred on the slot."""
    gui = display.get("gui", {})
    rx, ry, rz = gui.get("rotation", [0, 0, 0])
    tx, ty, tz = (max(-80.0, min(80.0, v)) / 16 for v in gui.get("translation", [0, 0, 0]))
    sx, sy, sz = (max(-4.0, min(4.0, v)) for v in gui.get("scale", [1, 1, 1]))
    # Quaternionf.rotationXYZ: Rx · Ry · Rz
    matrix = _mul(_mul(_rotation("x", rx), _rotation("y", ry)), _rotation("z", rz))

    def transform(p: Vector) -> Vector:
        v = (sx * (p[0] / 16 - 0.5), sy * (p[1] / 16 - 0.5), sz * (p[2] / 16 - 0.5))
        r = _apply(matrix, v)
        return (r[0] + tx, r[1] + ty, r[2] + tz)

    return transform, matrix


def _resolve(textures: dict[str, str], reference: str) -> str:
    seen = set()
    while reference.startswith("#"):
        key = reference[1:]
        if key in seen or key not in textures:
            raise ValueError(f"Texture variable {reference} is not defined")
        seen.add(key)
        reference = textures[key]
    return reference


def render_icon(pack: ResourcePack, model_id: str, cell: int, pixels: int) -> Image.Image:
    """Model drawn in a slot centred in a `cell`×`cell` GUI-pixel square, `pixels` per GUI pixel."""
    model = pack.model(model_id)
    to_block, rotation = _gui_transform(model["display"])
    size = cell * pixels
    image = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    canvas = image.load()
    depth = [[-math.inf] * size for _ in range(size)]
    textures: dict[str, Image.Image] = {}

    def to_screen(p: Vector) -> Vector:
        # slot of 16 GUI pixels per block, y down, centred in the cell
        return (size / 2 + p[0] * 16 * pixels, size / 2 - p[1] * 16 * pixels, p[2])

    for element in model["elements"]:
        low, high = element["from"], element["to"]
        turn = _element_transform(element)
        element_rotation = element.get("rotation") or {}
        for direction, face in element.get("faces", {}).items():
            corners, normal = FACES[direction]
            if element_rotation.get("angle"):
                normal = _apply(_rotation(element_rotation["axis"], element_rotation["angle"]), normal)
            normal = _apply(rotation, normal)
            if normal[2] <= 1e-6:
                continue  # facing away from the viewer
            points = [to_screen(to_block(turn(tuple((low, high)[c[i]][i] for i in range(3))))) for c in corners]
            u1, v1, u2, v2 = face.get("uv", _default_uv(direction, low, high))
            uvs = [(u1, v1), (u2, v1), (u2, v2), (u1, v2)]
            turns = (face.get("rotation", 0) // 90) % 4
            uvs = uvs[turns:] + uvs[:turns]
            name = _resolve(model["textures"], face["texture"])
            if name not in textures:
                textures[name] = pack.texture(name)
            texture = textures[name]
            light = 0.6 + 0.4 * normal[2]  # front-lit item
            _fill(canvas, depth, size, points, uvs, texture, light)
    return image


def _default_uv(direction: str, low: list[float], high: list[float]) -> list[float]:
    x1, y1, z1 = low
    x2, y2, z2 = high
    return {
        "north": [16 - x2, 16 - y2, 16 - x1, 16 - y1], "south": [x1, 16 - y2, x2, 16 - y1],
        "west": [z1, 16 - y2, z2, 16 - y1], "east": [16 - z2, 16 - y2, 16 - z1, 16 - y1],
        "up": [x1, z1, x2, z2], "down": [x1, 16 - z2, x2, 16 - z1],
    }[direction]


def _fill(canvas, depth, size: int, points, uvs, texture: Image.Image, light: float):
    """Parallelogram face: inverse affine map from each pixel centre to (a, b) on the face."""
    origin, right, down = points[0], points[1], points[3]
    ax, ay = right[0] - origin[0], right[1] - origin[1]
    bx, by = down[0] - origin[0], down[1] - origin[1]
    determinant = ax * by - ay * bx
    if abs(determinant) < 1e-9:
        return
    xs = [p[0] for p in points]
    ys = [p[1] for p in points]
    left, top = max(0, math.floor(min(xs))), max(0, math.floor(min(ys)))
    right_edge, bottom = min(size, math.ceil(max(xs))), min(size, math.ceil(max(ys)))
    pixels = texture.load()
    width, height = texture.size
    (u0, v0), (u1, v1), _, (u3, v3) = uvs
    for py in range(top, bottom):
        for px in range(left, right_edge):
            dx, dy = px + 0.5 - origin[0], py + 0.5 - origin[1]
            a = (dx * by - dy * bx) / determinant
            b = (ax * dy - ay * dx) / determinant
            if not (0 <= a <= 1 and 0 <= b <= 1):
                continue
            z = origin[2] + a * (right[2] - origin[2]) + b * (down[2] - origin[2])
            if z <= depth[py][px]:
                continue
            u = u0 + a * (u1 - u0) + b * (u3 - u0)
            v = v0 + a * (v1 - v0) + b * (v3 - v0)
            tx = min(width - 1, max(0, int(u / 16 * width)))
            ty = min(height - 1, max(0, int(v / 16 * height)))
            r, g, bl, alpha = pixels[tx, ty]
            if alpha < 26:  # cutout, like the game's item shader
                continue
            depth[py][px] = z
            canvas[px, py] = (round(r * light), round(g * light), round(bl * light), 255)


def _interior(frame: Image.Image) -> Image.Image:
    """Mask of the frame's inner area: pixels of the centre colour connected to the centre."""
    pixels = frame.load()
    width, height = frame.size
    start = (width // 2, height // 2)
    colour = pixels[start]
    mask = Image.new("L", frame.size, 0)
    inside = mask.load()
    stack = [start]
    while stack:
        x, y = stack.pop()
        if inside[x, y] or pixels[x, y] != colour:
            continue
        if x in (0, width - 1) or y in (0, height - 1):
            raise ValueError("the emblem frame has no closed inner area")
        inside[x, y] = 255
        stack += [(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)]
    return mask


def _dot(x: float, y: float, axis: tuple[float, float]) -> float:
    return x * axis[0] + y * axis[1]


def emblem_texture(icon: Image.Image, frame: Image.Image) -> Image.Image:
    """The frame, EMBLEM_PIXELS times bigger, with the upper half of the weapon (cut across its
    diagonal) inside: the cut on the bottom-left border, the tip TIP_GAP from the top-right
    border, everything clipped to the inner area so it never covers the border."""
    k = EMBLEM_PIXELS
    frame = frame.convert("RGBA")
    interior = _interior(frame).resize((frame.width * k, frame.height * k), Image.Resampling.NEAREST)

    # inner area along the diagonal through its centre
    inside = interior.load()
    points = [(x + 0.5, y + 0.5) for y in range(interior.height) for x in range(interior.width) if inside[x, y]]
    cx = sum(p[0] for p in points) / len(points)
    cy = sum(p[1] for p in points) / len(points)
    axis = [_dot(x - cx, y - cy, ALONG) for x, y in points if abs(_dot(x - cx, y - cy, ACROSS)) <= 0.5]
    start, end = min(axis) - 0.5, max(axis) + 0.5 - TIP_GAP * k

    # upper half of the weapon along the same diagonal
    icon = icon.copy()
    pixels = icon.load()
    opaque = [(x + 0.5, y + 0.5) for y in range(icon.height) for x in range(icon.width) if pixels[x, y][3]]
    if not opaque:
        raise ValueError("the model renders as an empty image")
    lengths = [_dot(x, y, ALONG) for x, y in opaque]
    middle, tip = (min(lengths) + max(lengths)) / 2, max(lengths)
    across = []
    for (x, y), length in zip(opaque, lengths):
        if length < middle:
            pixels[int(x), int(y)] = (0, 0, 0, 0)
        else:
            across.append(_dot(x, y, ACROSS))
    centre = (min(across) + max(across)) / 2

    # scale the half so it spans start..end, then place it on the diagonal of the frame
    scale = (end - start) / (tip - middle)
    size = (max(1, round(icon.width * scale)), max(1, round(icon.height * scale)))
    half = icon.resize(size, Image.Resampling.BOX if scale <= 1 else Image.Resampling.BICUBIC)
    scale_x, scale_y = size[0] / icon.width, size[1] / icon.height
    left = cx + ALONG[0] * (start - middle * scale_x) - ACROSS[0] * centre * scale_x
    top = cy + ALONG[1] * (start - middle * scale_y) - ACROSS[1] * centre * scale_y
    layer = Image.new("RGBA", interior.size, (0, 0, 0, 0))
    layer.paste(half, (round(left), round(top)), half)
    layer.putalpha(ImageChops.multiply(layer.getchannel("A"), interior))

    emblem = frame.resize(interior.size, Image.Resampling.NEAREST)
    emblem.alpha_composite(layer)
    return emblem
