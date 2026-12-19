"""Fonts read the way Minecraft reads them, from a resource pack on top of the game jar.

- `advance`: width of a character. Bitmap: `floor(0.5 + width * scale) + 1`, where width is the
  last non-transparent column of the cell; space: the declared value.
- `glyph`: image and vertical position of the character, for previews.

Like the game, the providers of a font are those of every source in priority order (the pack
first, then the vanilla jar). Unihex and TTF providers (unifont) are not read: characters that
exist only there raise MissingGlyph.
"""

import json
import math
import struct
import zipfile
import zlib
from dataclasses import dataclass
from pathlib import Path

from PIL import Image

__all__ = ["FontMetrics", "Glyph", "MissingGlyph", "decode_png"]


class MissingGlyph(ValueError):
    pass


@dataclass(frozen=True)
class Glyph:
    image: Image.Image | None  # None for characters of a space provider
    scale: float
    ascent: int
    advance: int


def decode_png(data: bytes) -> Image.Image:
    """Decode a PNG to RGBA.

    The textures of the tooltip GUI have wrong zlib checksums and trailing data that Pillow
    rejects, so the image data is inflated in raw mode, ignoring the checksum.
    """
    pos = 8
    header: tuple[int, ...] | None = None
    palette = b""
    transparency = b""
    chunks: list[bytes] = []
    while pos < len(data):
        (length,) = struct.unpack(">I", data[pos : pos + 4])
        kind = data[pos + 4 : pos + 8]
        body = data[pos + 8 : pos + 8 + length]
        pos += 12 + length
        if kind == b"IHDR":
            header = struct.unpack(">IIBBBBB", body)
        elif kind == b"PLTE":
            palette = body
        elif kind == b"tRNS":
            transparency = body
        elif kind == b"IDAT":
            chunks.append(body)
        elif kind == b"IEND":
            break
    if header is None:
        raise ValueError(f"Invalid PNG: {path}")
    width, height, depth, color_type, _, _, interlace = header
    if interlace:
        raise ValueError(f"Interlaced PNG not supported: {path}")

    raw = zlib.decompressobj(-15).decompress(b"".join(chunks)[2:])
    channels = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[color_type]
    bpp = max(1, channels * depth // 8)
    stride = math.ceil(width * channels * depth / 8)
    rows: list[bytearray] = []
    previous = bytearray(stride)
    for y in range(height):
        start = y * (stride + 1)
        kind = raw[start]
        line = bytearray(raw[start + 1 : start + 1 + stride])
        for i in range(stride):
            a = line[i - bpp] if i >= bpp else 0
            b = previous[i]
            c = previous[i - bpp] if i >= bpp else 0
            if kind == 1:
                line[i] = (line[i] + a) & 255
            elif kind == 2:
                line[i] = (line[i] + b) & 255
            elif kind == 3:
                line[i] = (line[i] + ((a + b) >> 1)) & 255
            elif kind == 4:
                p = a + b - c
                pa, pb, pc = abs(p - a), abs(p - b), abs(p - c)
                line[i] = (line[i] + (a if pa <= pb and pa <= pc else b if pb <= pc else c)) & 255
        rows.append(line)
        previous = line

    if depth == 8 and color_type == 6:
        return Image.frombytes("RGBA", (width, height), b"".join(rows))
    if depth == 8 and color_type == 2:
        return Image.frombytes("RGB", (width, height), b"".join(rows)).convert("RGBA")

    out = bytearray(width * height * 4)
    gray_key = struct.unpack(">H", transparency[:2])[0] if color_type == 0 and len(transparency) >= 2 else None
    for y, line in enumerate(rows):

        def sample(index: int) -> int:
            if depth == 8:
                return line[index]
            if depth == 16:
                return line[index * 2]
            per_byte = 8 // depth
            return (line[index // per_byte] >> (8 - depth * (index % per_byte + 1))) & ((1 << depth) - 1)

        for x in range(width):
            o = (y * width + x) * 4
            if color_type == 3:
                index = sample(x)
                out[o : o + 3] = palette[index * 3 : index * 3 + 3]
                out[o + 3] = transparency[index] if index < len(transparency) else 255
            elif color_type == 0:
                value = sample(x)
                out[o : o + 3] = bytes([value * 255 // ((1 << depth) - 1)] * 3)
                out[o + 3] = 0 if value == gray_key else 255
            elif color_type == 4:
                out[o : o + 3] = bytes([sample(x * 2)] * 3)
                out[o + 3] = sample(x * 2 + 1)
            else:
                values = [sample(x * channels + k) for k in range(channels)]
                out[o : o + 3] = bytes(values[:3])
                out[o + 3] = values[3] if channels == 4 else 255
    return Image.frombytes("RGBA", (width, height), bytes(out))


class _Bitmap:
    """Bitmap provider: the texture is decoded only when the first character is requested."""

    def __init__(self, metrics: "FontMetrics", spec: dict):
        if spec["ascent"] > spec.get("height", 8):
            # Minecraft rejects the whole font in this case ("Ascent X higher than height Y")
            raise ValueError(f"Bitmap {spec['file']}: ascent {spec['ascent']} higher than height {spec.get('height', 8)}")
        self.metrics = metrics
        self.spec = spec
        self.rows = spec["chars"]
        self.codes = {ord(c) for row in self.rows for c in row} - {0}
        self.glyphs: dict[int, Glyph] | None = None

    def __contains__(self, code: int) -> bool:
        return code in self.codes

    def __getitem__(self, code: int) -> Glyph:
        if self.glyphs is None:
            self.glyphs = self._load()
        return self.glyphs[code]

    def _load(self) -> dict[int, Glyph]:
        sheet = self.metrics.texture(self.spec["file"])
        cell_w = sheet.width // len(self.rows[0])
        cell_h = sheet.height // len(self.rows)
        scale = self.spec.get("height", 8) / cell_h
        alpha = sheet.getchannel("A").load()
        glyphs: dict[int, Glyph] = {}
        for ry, row in enumerate(self.rows):
            for rx, char in enumerate(row):
                code = ord(char)
                if code == 0 or code in glyphs:
                    continue
                left, top = rx * cell_w, ry * cell_h
                width = 0
                for x in range(cell_w - 1, -1, -1):
                    if any(alpha[left + x, top + y] for y in range(cell_h)):
                        width = x + 1
                        break
                glyphs[code] = Glyph(
                    image=sheet.crop((left, top, left + cell_w, top + cell_h)),
                    scale=scale,
                    ascent=self.spec["ascent"],
                    advance=math.floor(0.5 + width * scale) + 1,
                )
        return glyphs


def _asset_path(resource: str, folder: str, suffix: str) -> str:
    """minecraft:font/ascii.png → assets/minecraft/<folder>/font/ascii.png"""
    namespace, _, path = resource.rpartition(":")
    if not path.endswith(suffix):
        path += suffix
    return f"assets/{namespace or 'minecraft'}/{folder}/{path}"


class _Source:
    """A resource pack folder or a jar/zip with an assets/ folder."""

    def __init__(self, location: Path):
        self.location = Path(location)
        if self.location.is_dir():
            self.archive = None
        elif self.location.is_file():
            self.archive = zipfile.ZipFile(self.location)
        else:
            raise FileNotFoundError(f"Font source not found: {self.location}")

    def read(self, path: str) -> bytes | None:
        if self.archive is None:
            file = self.location / path
            return file.read_bytes() if file.is_file() else None
        try:
            return self.archive.read(path)
        except KeyError:
            return None


class FontMetrics:
    """The fonts of a stack of sources (highest priority first)."""

    def __init__(self, *sources: Path):
        self.sources = [_Source(source) for source in sources]
        self._fonts: dict[str, list[object]] = {}
        self._textures: dict[str, Image.Image] = {}

    def read(self, path: str) -> bytes | None:
        """First source that has the file at `path` (relative to the pack root)."""
        for source in self.sources:
            data = source.read(path)
            if data is not None:
                return data
        return None

    def texture(self, file: str) -> Image.Image:
        if file not in self._textures:
            data = self.read(_asset_path(file, "textures", ".png"))
            if data is None:
                raise FileNotFoundError(f"Texture not found: {file}")
            self._textures[file] = decode_png(data)
        return self._textures[file]

    def _providers(self, font: str) -> list[object]:
        font = font if ":" in font else f"minecraft:{font}"
        if font in self._fonts:
            return self._fonts[font]
        self._fonts[font] = providers = []
        for source in self.sources:
            data = source.read(_asset_path(font, "font", ".json"))
            if data is None:
                continue
            for spec in json.loads(data.decode("utf-8-sig"))["providers"]:
                if spec.get("filter", {}).get("uniform") is True:
                    continue
                kind = spec["type"]
                if kind == "reference":
                    providers.append(spec["id"])
                elif kind == "space":
                    providers.append({ord(k): Glyph(None, 1, 0, v) for k, v in spec["advances"].items()})
                elif kind == "bitmap":
                    providers.append(_Bitmap(self, spec))
        return providers

    def glyph(self, font: str, char: str) -> Glyph:
        found = self._lookup(font, ord(char), set())
        if found is None:
            raise MissingGlyph(f"character U+{ord(char):04X} ({char!r}) does not exist in font {font}")
        return found

    def _lookup(self, font: str, code: int, seen: set[str]) -> Glyph | None:
        font = font if ":" in font else f"minecraft:{font}"
        if font in seen:
            return None
        seen.add(font)
        for provider in self._providers(font):
            if isinstance(provider, str):
                found = self._lookup(provider, code, seen)
                if found is not None:
                    return found
            elif code in provider:
                return provider[code]
        return None

    def advance(self, font: str, char: str) -> int:
        return self.glyph(font, char).advance

    def width(self, text: str, font: str = "minecraft:default") -> int:
        return sum(self.advance(font, char) for char in text)
