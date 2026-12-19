"""Draws the code-drawn effect sprites and the particle textures (art/vfx/README.md).

    uv run --project <beet monorepo> python tools/build_vfx.py

Writes art/vfx/sprites/<name>_<frame>.png for every sprite of landryl.sprites.SPRITES and
art/vfx/particles/<name>.png for every particle texture, and prints one line per sprite.
It only (re)writes those files: the other files of art/vfx/sprites/ are made elsewhere.
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from landryl.sprites import PARTICLES, SPRITES  # noqa: E402


def main():
    root = Path(__file__).resolve().parents[1] / "art" / "vfx"
    sprites = root / "sprites"
    particles = root / "particles"
    sprites.mkdir(parents=True, exist_ok=True)
    particles.mkdir(parents=True, exist_ok=True)
    for name, draw in SPRITES.items():
        frames = draw()
        for i, frame in enumerate(frames):
            frame.save(sprites / f"{name}_{i}.png")
        print(f"{name} {frames[0].width}x{frames[0].height} {len(frames)} frames")
    for name, draw in PARTICLES.items():
        image = draw()
        image.save(particles / f"{name}.png")
        print(f"{name} {image.width}x{image.height} 1 frame")


if __name__ == "__main__":
    main()
