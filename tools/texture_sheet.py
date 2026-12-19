"""A sheet of textures side by side, enlarged, each with its name and size: to look at the
textures of a resource pack or at the effect sprites of this project.

    uv run --project <beet monorepo> python tools/texture_sheet.py <folder> <sheet.png> <zoom> <glob> [<glob> ...] [--palette NAME]

    ... tools/texture_sheet.py art/vfx/sprites art/vfx/sheet.png 6 "slash_*.png" --palette blood
    ... tools/texture_sheet.py "<a resource pack>/assets/minecraft/textures" out.png 8 "particle/*.png"

It also reads the textures whose checksums are wrong on purpose, which a plain image reader
refuses (landryl/font.py decode_png). --palette colours the sprites drawn in greys as the
build does (landryl/palette.py).
"""
import argparse
import sys
from pathlib import Path

from PIL import Image, ImageDraw

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from landryl.font import decode_png  # noqa: E402
from landryl.palette import colourize, is_ramp  # noqa: E402

WIDTH = 1500
CELL = 150  # narrowest cell: room for the name
BACKGROUND = (40, 44, 52, 255)


def sheet(images: list[tuple[str, Image.Image]], zoom: int) -> Image.Image:
    placed = []
    x = y = row = 0
    for name, image in images:
        width, height = image.width * zoom, image.height * zoom
        if height > 700:
            width, height = int(width * 700 / height), 700
        if x + max(width, CELL) > WIDTH:
            x, y, row = 0, y + row + 16, 0
        placed.append((name, image, x, y, width, height))
        x += max(width, CELL) + 8
        row = max(row, height + 14)
    result = Image.new("RGBA", (WIDTH, y + row + 16), BACKGROUND)
    draw = ImageDraw.Draw(result)
    for name, image, x, y, width, height in placed:
        for top in range(0, height, 8):  # checkerboard under the transparent pixels
            for left in range(0, width, 8):
                shade = 70 if (left // 8 + top // 8) % 2 else 90
                draw.rectangle((x + left, y + 12 + top, x + min(left + 7, width - 1), y + 12 + min(top + 7, height - 1)), fill=(shade, shade, shade, 255))
        result.alpha_composite(image.resize((width, height), Image.NEAREST), (x, y + 12))
        draw.text((x, y), f"{name} {image.width}x{image.height}", fill=(230, 230, 230, 255))
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("folder", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("zoom", type=int)
    parser.add_argument("patterns", nargs="+")
    parser.add_argument("--palette", help="colour the grey sprites with this palette (landryl/palette.py)")
    options = parser.parse_args()
    images = []
    for pattern in options.patterns:
        for file in sorted(options.folder.glob(pattern)):
            image = decode_png(file.read_bytes())
            if options.palette and is_ramp(image):
                image = colourize(image, options.palette)
            images.append((file.stem, image))
    if not images:
        sys.exit(f"no texture matches {options.patterns} in {options.folder}")
    options.output.parent.mkdir(parents=True, exist_ok=True)
    sheet(images, options.zoom).save(options.output)
    print(f"{options.output}: {len(images)} textures")


if __name__ == "__main__":
    main()
