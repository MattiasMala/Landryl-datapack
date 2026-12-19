"""Writes landryl/monster_types.txt: the monsters of the game (the entity types whose MobCategory
is MONSTER), asked of the game's own entity type registry (tools/game/mobs.py). They become
the entity type tag weapons:monster, the enemies an allied wild animal of Wild Call hunts by
itself (src/data/weapons/module/nodes/telum_beastmaster.bolt).

    uv run --project <beet monorepo> --with jpype1 python tools/build_monsters.py

Run it again when the version of the game changes; tools/check_load.py fails when the file is
not what this script would write.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from game.mobs import monster_types  # noqa: E402

TARGET = Path(__file__).resolve().parents[1] / "landryl" / "monster_types.txt"


def main():
    names = monster_types()
    TARGET.write_text("\n".join(names) + "\n", encoding="utf-8", newline="\n")
    print(f"{TARGET.name}: {len(names)} entity types")


if __name__ == "__main__":
    main()
