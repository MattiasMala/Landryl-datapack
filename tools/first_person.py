"""How the game holds a weapon in first person, as a pose of the attack display (Pose in
landryl/moves.py): where the grip is, how the weapon is turned, its size. An animation that starts
or ends in this pose takes the place of the weapon in the hand without a jump.

    uv run --project <beet monorepo> python tools/first_person.py
    uv run --project <beet monorepo> python tools/first_person.py telum hunting_bow gladius minecraft:item/iron_sword
    uv run --project <beet monorepo> python tools/first_person.py telum hunting_bow --on shot.png --crosshair 264,240 --height 1018

Without arguments: every weapon of the built pack. With pairs of a category and a model of the
resource pack: those (a bare name is a NewDefault weapon, minecraft:item/cit/<name>).
--on draws the first weapon over a screenshot of the game, to see that the pose is the one of
the game: give the pixel of the crosshair and the height of the game window when the picture
is a part of the window. The picture is written to previews/first_person_try.png, which the
next build removes.

The pose comes from the model's own firstperson_righthand transform and from where the game
puts the right hand (ItemInHandRenderer.applyItemArmTransform). The game always draws the hand
with a field of view of 70; a display is drawn with the player's own, so at another field of
view the two do not meet.
"""
import argparse
import math
import re
import sys
from pathlib import Path

import yaml
from PIL import Image, ImageDraw

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))

from landryl.hold import HOLD, hold_model  # noqa: E402
from landryl.item_icon import ResourcePack, _apply, _mul, _rotation  # noqa: E402
from landryl.moves import Pose, State, _placer, _texels  # noqa: E402

ARM = (0.56, -0.52, -0.72)  # the right hand in first person: blocks to the right, up, towards the player
TO_DISPLAY = [[-1, 0, 0], [0, 1, 0], [0, 0, -1]]  # that frame → the one of a display: left, up, ahead
HAND_FOV = 70

CONFIG = yaml.safe_load((PROJECT / "beet.yml").read_text(encoding="utf-8"))["meta"]["weapons"]
PACK = ResourcePack(PROJECT / CONFIG["resource_pack"], Path(CONFIG["game_jar"]))


def built_weapons() -> list[tuple[str, str]]:
    """Category and model of every weapon of the built pack (weapons:load, the hold models)."""
    load = (PROJECT / "data/weapons/function/load.mcfunction").read_text(encoding="utf-8")
    found = []
    for weapon_id, category in re.findall(r'models\.(\w+) set value \{kind: "weapon".*?category: "(\w+)"', load):
        hold = PACK.folder / f"assets/weapons/models/hold/{weapon_id}.json"
        if "__" not in weapon_id and hold.is_file():  # not the tier variants: same model
            found.append((category, yaml.safe_load(hold.read_text(encoding="utf-8"))["parent"]))
    return found


def first_person(model_id: str, category: str) -> Pose:
    """The pose that shows the model as the right hand holds it in first person."""
    held = hold_model(PACK, model_id, category)
    shown = PACK.model(model_id)["display"].get("firstperson_righthand", {})
    rx, ry, rz = shown.get("rotation", [0, 0, 0])
    turned = _mul(_rotation("x", rx), _mul(_rotation("y", ry), _rotation("z", rz)))
    size = shown.get("scale", [1, 1, 1])
    middle = tuple(arm + moved / 16 for arm, moved in zip(ARM, shown.get("translation", [0, 0, 0])))
    sized = [[turned[row][column] * size[column] for column in range(3)] for row in range(3)]
    to_model = [[held.matrix[column][row] for column in range(3)] for row in range(3)]
    rotation = _mul(TO_DISPLAY, _mul(turned, to_model))
    hand = _apply(TO_DISPLAY, tuple(a + b for a, b in zip(middle, _apply(sized, held.grip))))
    # rotation = Ry(-turn) · Rx(tilt) · Ry(-roll), the turns of a Pose that does not lean
    tilt = math.degrees(math.acos(max(-1.0, min(1.0, rotation[1][1]))))
    turn = -math.degrees(math.atan2(rotation[0][1], rotation[2][1]))
    roll = -math.degrees(math.atan2(rotation[1][0], -rotation[1][2]))
    if abs(abs(turn) - 180) < 0.05 and abs(abs(roll) - 180) < 0.05:  # the same turn, said plainly: leaning back
        tilt, turn, roll = -tilt, 0.0, 0.0
    return Pose(tuple(round(value, 3) for value in hand), tilt=round(tilt, 1), turn=round(turn, 1), roll=round(roll, 1), scale=round(size[0] / held.scale, 3))


def over(picture: Path, crosshair: tuple[float, float] | None, height: float | None, model_id: str, category: str, pose: Pose) -> Image.Image:
    """The weapon in the pose, drawn in green over a screenshot of the game."""
    shot = Image.open(picture).convert("RGBA")
    centre = crosshair or (shot.width / 2, shot.height / 2)
    focal = (height or shot.height) / 2 / math.tan(math.radians(HAND_FOV / 2))
    place = _placer(State(pose.hand, pose.rotation, pose.scale, (0, 0), 0))
    faces = []
    for texel in _texels(PACK, model_id, hold_model(PACK, model_id, category)):
        seen = [place(corner) for corner in texel.corners]
        if min(point[2] for point in seen) > 0.05:
            faces.append((sum(point[2] for point in seen), [(centre[0] - point[0] * focal / point[2], centre[1] - point[1] * focal / point[2]) for point in seen]))
    layer = Image.new("RGBA", shot.size, (0, 0, 0, 0))
    draw = ImageDraw.Draw(layer)
    for _, polygon in sorted(faces, key=lambda face: -face[0]):
        draw.polygon(polygon, fill=(0, 255, 0, 110), outline=(0, 120, 0, 255))
    return Image.alpha_composite(shot, layer)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("pairs", nargs="*", help="category model ...")
    parser.add_argument("--on", type=Path, help="a screenshot of the game to draw the first weapon over")
    parser.add_argument("--crosshair", help="x,y of the crosshair in the screenshot (default: its middle)")
    parser.add_argument("--height", type=float, help="height of the game window in pixels (default: the one of the screenshot)")
    arguments = parser.parse_args()
    if len(arguments.pairs) % 2 or not set(arguments.pairs[::2]) <= set(HOLD):
        sys.exit(f"give pairs: a category ({', '.join(HOLD)}) and a model")
    weapons = [(category, model if "/" in model else f"minecraft:item/cit/{model}") for category, model in zip(arguments.pairs[::2], arguments.pairs[1::2])] or built_weapons()
    for category, model_id in weapons:
        pose = first_person(model_id, category)
        print(f"{category:8} {model_id.rpartition('/')[2]:28} Pose({pose.hand}, tilt={pose.tilt:g}, turn={pose.turn:g}, roll={pose.roll:g}, scale={pose.scale:g})")
    if arguments.on:
        category, model_id = weapons[0]
        crosshair = tuple(float(value) for value in arguments.crosshair.split(",")) if arguments.crosshair else None
        target = PROJECT / CONFIG["previews"] / "first_person_try.png"
        over(arguments.on, crosshair, arguments.height, model_id, category, first_person(model_id, category)).save(target)
        print(target)
