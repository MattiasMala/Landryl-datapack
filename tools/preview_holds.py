"""Tries weapon models before a weapon uses them: how the attack display would hold each one
(landryl/hold.py), seen from the side (the leading side to the right) and from the front, the
grip at the red ring, the length of the category as a bar.

    uv run --project <beet monorepo> python tools/preview_holds.py gladius dark_katana gravis great_hammer telum minecraft:item/bow

Pairs of a category and a model of the resource pack; a bare name is a NewDefault weapon
(minecraft:item/cit/<name>). The sheet is written to previews/holds_try.png, which the next
build removes. The weapons of the pack themselves are drawn by every build: previews/holds.png.
"""
import sys
from pathlib import Path

import yaml

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))

from landryl.hold import HOLD, hold_preview  # noqa: E402
from landryl.item_icon import ResourcePack  # noqa: E402

CONFIG = yaml.safe_load((PROJECT / "beet.yml").read_text(encoding="utf-8"))["meta"]["weapons"]

arguments = sys.argv[1:]
if not arguments or len(arguments) % 2 or not set(arguments[::2]) <= set(HOLD):
    sys.exit(f"give pairs: a category ({', '.join(HOLD)}) and a model")
pack = ResourcePack(PROJECT / CONFIG["resource_pack"], Path(CONFIG["game_jar"]))
entries = [(model.rpartition("/")[2], category, model if "/" in model else f"minecraft:item/cit/{model}") for category, model in zip(arguments[::2], arguments[1::2])]
target = PROJECT / CONFIG["previews"] / "holds_try.png"
hold_preview(pack, entries).save(target)
print(f"{len(entries)} models: {target}")
