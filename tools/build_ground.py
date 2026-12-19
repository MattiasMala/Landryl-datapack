"""Writes landryl/ground_blocks.txt: the blocks of the game a blow heaves and chips (docs/combat,
"The weight of a blow"), asked of the game's own registry (tools/game/blocks.py).

    uv run --project <beet monorepo> --with jpype1 python tools/build_ground.py

Run it again when the version of the game changes; tools/check_load.py fails when the file is
not what this script would write.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from game.blocks import ground_blocks  # noqa: E402

TARGET = Path(__file__).resolve().parents[1] / "landryl" / "ground_blocks.txt"


def main():
    names = ground_blocks()
    TARGET.write_text("\n".join(names) + "\n", encoding="utf-8", newline="\n")
    print(f"{TARGET.name}: {len(names)} blocks")


if __name__ == "__main__":
    main()
