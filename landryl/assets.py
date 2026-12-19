"""Per-item files of the resource pack, written on every build (`WeaponAssets`):
  assets/weapons/items/<id>.json            item definition (component minecraft:item_model)
  assets/weapons/models/hold/<id>.json      weapons: the model an attack display shows (landryl/hold.py),
                                            and <id>_pull_<n>.json for a bow with its string drawn
  assets/weapons/font/emblem/<id>.json      font with the emblem (frame + item) as one glyph
  assets/weapons/textures/font/emblem/<id>.png

The item definition of a weapon picks the model by where the item is drawn:
  - on an attack display (display context "head"): the hold model; for a bow the stage of the
    draw is the first float of minecraft:custom_model_data (weapons:move/stage_<n>);
  - in a hand: nothing while the first flag of minecraft:custom_model_data is set
    (weapons:move/hide, set while the display shows the attack), the model otherwise;
  - anywhere else (slot, ground, frame): the model.
It also turns off the lowering of the hand when the stack changes, or every hide would play it.
"""

import json
import shutil
from pathlib import Path
from typing import Any

from beet import ErrorMessage

from .font import Glyph
from .hold import HoldModel, hold_model, pull_models
from .item_icon import EMBLEM_ICON, ResourcePack, emblem_texture, render_icon

__all__ = ["WeaponAssets", "weapon_definition", "hold_resource"]

RENDER_CELL = 32  # GUI pixels around the slot when rendering (the model may overflow the slot)
RENDER_PIXELS = 16  # render resolution, image pixels per GUI pixel (then filtered down)
HAND_CONTEXTS = ["firstperson_righthand", "firstperson_lefthand", "thirdperson_righthand", "thirdperson_lefthand"]
DISPLAY_CONTEXT = "head"  # item_display of the attack display (weapons:move/display/setup)


def hold_resource(weapon_id: str, stage: int = 0) -> str:
    """Model of the attack display; stage 1.. = a bow with its string drawn."""
    return f"weapons:hold/{weapon_id}" + (f"_pull_{stage}" if stage else "")


def _model(resource: str) -> dict[str, Any]:
    return {"type": "minecraft:model", "model": resource}


def weapon_definition(model_id: str, held: list[str]) -> dict[str, Any]:
    """Item definition of a weapon. `held`: the hold model, then the ones of each stage of the draw."""
    shown = _model(held[0])
    if len(held) > 1:
        shown = {
            "type": "minecraft:range_dispatch", "property": "minecraft:custom_model_data", "index": 0,
            "entries": [{"threshold": stage - 0.5, "model": _model(resource)} for stage, resource in enumerate(held[1:], 1)],
            "fallback": shown,
        }
    in_hand = {"type": "minecraft:condition", "property": "minecraft:custom_model_data", "index": 0,
               "on_true": {"type": "minecraft:empty"}, "on_false": _model(model_id)}
    return {
        "hand_animation_on_swap": False,
        "model": {
            "type": "minecraft:select", "property": "minecraft:display_context",
            "cases": [{"when": DISPLAY_CONTEXT, "model": shown}, {"when": HAND_CONTEXTS, "model": in_hand}],
            "fallback": _model(model_id),
        },
    }


class WeaponAssets:
    """Created once per build: it removes the files of the previous build, so items that no
    longer exist leave nothing behind."""

    FOLDERS = ("assets/weapons/items", "assets/weapons/models/hold", "assets/weapons/font/emblem", "assets/weapons/textures/font/emblem")

    def __init__(self, folder: Path, jar: Path):
        self.pack = ResourcePack(folder, jar)
        self.folder = Path(folder)
        self.icons: dict[str, Any] = {}  # model id → rendered icon (tier variants share it)
        self.holds: dict[tuple[str, str], HoldModel] = {}  # (model id, category) → measured model
        for name in self.FOLDERS:
            shutil.rmtree(self.folder / name, ignore_errors=True)

    def emblem(self, item_id: str, model_id: str, frame: Glyph):
        """Writes the emblem (emblem_font): `frame` is the frame glyph of the tooltip GUI the
        emblem replaces, same size and position."""
        try:
            if model_id not in self.icons:
                self.icons[model_id] = render_icon(self.pack, model_id, RENDER_CELL, RENDER_PIXELS)
            emblem = emblem_texture(self.icons[model_id], frame.image)
        except (FileNotFoundError, ValueError) as error:
            raise ErrorMessage(f"model {model_id!r} of {item_id!r}: {error}") from None
        texture = self.folder / f"assets/weapons/textures/font/emblem/{item_id}.png"
        texture.parent.mkdir(parents=True, exist_ok=True)
        emblem.save(texture)
        self._write(f"assets/weapons/font/emblem/{item_id}.json", {"providers": [{
            "type": "bitmap", "file": f"weapons:font/emblem/{item_id}.png",
            "height": round(frame.image.height * frame.scale), "ascent": frame.ascent, "chars": [EMBLEM_ICON],
        }]})

    def item(self, item_id: str, model_id: str):
        """Writes the item definition of an item that is only ever drawn as its model (armour)."""
        self._write(f"assets/weapons/items/{item_id}.json", {"model": _model(model_id)})

    def hold(self, model_id: str, category: str) -> HoldModel:
        """The model measured for the attack display (landryl/hold.py)."""
        if (model_id, category) not in self.holds:
            self.holds[model_id, category] = hold_model(self.pack, model_id, category)
        return self.holds[model_id, category]

    def weapon(self, weapon_id: str, model_id: str, category: str):
        """Writes the hold models and the item definition of a weapon."""
        try:
            display = self.hold(model_id, category).display
            stages = pull_models(self.pack, model_id)
        except (FileNotFoundError, ValueError) as error:
            raise ErrorMessage(f"model {model_id!r} of weapon {weapon_id!r}: {error}") from None
        held = []
        for stage, parent in enumerate([model_id, *stages]):
            held.append(hold_resource(weapon_id, stage))
            self._write(f"assets/weapons/models/{held[-1].partition(':')[2]}.json", {"parent": parent, "display": {DISPLAY_CONTEXT: display}})
        self._write(f"assets/weapons/items/{weapon_id}.json", weapon_definition(model_id, held))

    def _write(self, path: str, data: dict[str, Any]):
        file = self.folder / path
        file.parent.mkdir(parents=True, exist_ok=True)
        file.write_text(json.dumps(data, indent=2), encoding="utf-8")
