"""Loads the built data pack and the generated resource pack files with the game's own code
(tools/game/jvm.py), without opening the game:
- what the pack adds to the game's registries (its damage types, its enchantment) through the
  game's codecs;
- every function through the game's command parser, the macro functions of the moves and of
  the abilities with the arguments the pack gives them, and every function a command calls exists;
- predicates, item modifiers and loot tables through the game's codecs; hide, show and the
  bow stages applied to a real item stack;
- the item definitions through the client's codec, and the model each one draws for a stack
  in each display context (hidden in the hand only, the hold model on an attack display);
- the effects (landryl/vfx.py): the item definition of each one a function shows, the model it
  draws for each frame, the textures of the models and of the dust particles; the 3D models of
  the things the abilities leave (art/models) the same way, every frame of each, and no face
  of a model reaches outside its texture (the game refuses to bake such a model: in the world
  it is the purple and black cube);
- the font of the HUD (landryl/hud.py) through the client's codec, its textures, and the shader
  part that moves it in the game's text shader;
- the hold models through the client's model reader, and where the game's transform puts
  them against landryl/hold.py;
- the poses of the moves: the game's matrices for the display against landryl/moves.py, which
  draws previews/moves_<category>.png;
- the bow: the display at the end of a shot holds it where the game's first-person transform
  puts the bow in the hand.

    uv run --project <beet monorepo> --with jpype1 python tools/check_load.py     (or check.bat)

Run it after a build. The registries of this check are the game's plus what the pack adds to
them (tools/game/jvm.py registries), so the parser and the codecs know the pack's own names.
"""
import json
import math
import re
import struct
import sys
import zipfile
from pathlib import Path

from PIL import Image

sys.path.insert(0, str(Path(__file__).resolve().parent))
from game import jvm  # noqa: E402

jvm.start()
import jpype  # noqa: E402
from com.google.gson import JsonParser  # noqa: E402
from com.mojang.blaze3d.vertex import PoseStack  # noqa: E402
from com.mojang.math import Axis, Transformation  # noqa: E402
from com.mojang.serialization import JsonOps  # noqa: E402
from java.io import StringReader  # noqa: E402
from java.util import ArrayList  # noqa: E402
from net.minecraft.client import ClientBootstrap  # noqa: E402
from net.minecraft.client.renderer.item import ClientItem  # noqa: E402
from net.minecraft.client.resources.model.cuboid import CuboidModel  # noqa: E402
from net.minecraft.commands import Commands  # noqa: E402
from net.minecraft.commands.functions import CommandFunction  # noqa: E402
from net.minecraft.core.component import DataComponents  # noqa: E402
from net.minecraft.nbt import NbtOps, TagParser  # noqa: E402
from net.minecraft.resources import Identifier, RegistryOps  # noqa: E402
from net.minecraft.server.permissions import PermissionSet  # noqa: E402
from net.minecraft.world.item import ItemDisplayContext, ItemStack, Items  # noqa: E402
from net.minecraft.world.level.storage.loot import LootTable  # noqa: E402
from net.minecraft.world.level.storage.loot.functions import LootItemFunctions  # noqa: E402
from net.minecraft.world.level.storage.loot.predicates import LootItemCondition  # noqa: E402
from org.joml import Matrix4f, Quaternionf, Vector3f  # noqa: E402

PACK = jvm.PROJECT
RESOURCES = jvm.RESOURCE_PACK
failures = []


def fail(text):
    failures.append(text)
    print("FAIL", text)


# ---------------------------------------------------------------- what the pack adds to the registries
try:
    lookup = jvm.registries()
except ValueError as error:
    sys.exit(f"FAIL the game cannot decode {error}")
print(f"added to the game's registries: {', '.join(jvm.ADDED)}")
dispatcher = Commands(Commands.CommandSelection.DEDICATED, Commands.createValidationContext(lookup)).getDispatcher()
source = Commands.createCompilationContext(PermissionSet.ALL_PERMISSIONS)
ops = RegistryOps.create(JsonOps.INSTANCE, lookup)
# the tags that say what the pack's damage types do name types that exist
damage_types = {str(key.identifier()) for key in lookup.lookupOrThrow(jpype.JClass("net.minecraft.core.registries.Registries").DAMAGE_TYPE).listElementIds().toList()}
for file in sorted((PACK / "data").glob("*/tags/damage_type/*.json")):
    for value in json.loads(file.read_text(encoding="utf-8"))["values"]:
        if value not in damage_types:
            fail(f"damage type tag {file.name} names {value}, which does not exist")

# ---------------------------------------------------------------- functions
functions = {}
broken = []
files = sorted((PACK / "data").glob("*/function/**/*.mcfunction"))
for file in files:
    parts = file.relative_to(PACK / "data").parts
    name = f"{parts[0]}:{'/'.join(parts[2:])[:-len('.mcfunction')]}"
    lines = ArrayList()
    for line in file.read_text(encoding="utf-8").splitlines():
        lines.add(line)
    try:
        functions[name] = CommandFunction.fromLines(Identifier.parse(name), dispatcher, source, lines)
    except jpype.JException as error:
        broken.append((name, str(error.getMessage())))
print(f"functions: {len(functions)} of {len(files)} loaded")
for name, message in broken:
    print("   BROKEN", name, "-", message[:200])
    fail(f"function {name}: {message}")

# every function a command calls exists
called = set()
for file in files:
    for match in re.finditer(r"\bfunction (weapons:[a-z0-9_./-]+)", file.read_text(encoding="utf-8")):
        called.add(match.group(1))
known_names = set(functions) | {name for name, _ in broken}
missing = sorted(name for name in called if name not in known_names and not name.endswith("/"))  # a name ending in / goes on with a macro argument
print(f"function calls: {len(called)} different, {len(missing)} missing")
for name in missing:
    fail(f"a command calls {name}, which does not exist")

# macro functions of the moves and of the abilities with the arguments the pack gives them
MACROS = {
    "weapons:move/display/place": ['{x: 0.0d, y: -0.432d, z: 0.716d, yaw: -55.0f, pitch: 10.5f}', '{x: 0.0d, y: 0.0d, z: 0.0d, yaw: 0.0f, pitch: 0.0f}',
                                   '{x: 0.00012d, y: -7.8d, z: 3.9999d, yaw: -360.0f, pitch: -82.0f}'],
    "weapons:player/style": ['{id: "test_telum"}', '{id: "false_orb_of_dominance__cinis"}'],
    "weapons:ability/launch/still": ['{x: 0.5d, y: 64.0001d, z: 0.5d}', '{x: -1204.3312d, y: -59.9999d, z: 30000.0d}'],
    "weapons:hud/add": ['{pid: 3}'],
    "weapons:hud/show": ['{pid: 3, line: [{text: "\\ue000\\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}, {text: "\\ue013", font: "weapons:hud", color: "#5A5A59", shadow_color: 0}]}',
                         '{pid: 41, line: [""]}'],
    "weapons:ability/key/put": ['{slot: "hotbar.3", selected: 3}', '{slot: "inventory.20", selected: 0}'],
    "weapons:ability/key/swap_back": ['{slot: "hotbar.0", selected: 0}'],
    "weapons:loadout/show": ['{dialog: {type: "minecraft:multi_action", title: "Acies: abilities", pause: false, after_action: "none", columns: 3, '
                             'body: [{type: "minecraft:plain_message", width: 416, contents: {text: "Click a slot", color: "gray"}}, '
                             '{type: "minecraft:plain_message", width: 416, contents: {text: "", shadow_color: 0, extra: [{text: "", extra: [{text: "Puncture", color: "#E0485C"}], '
                             'click_event: {action: "run_command", command: "trigger weapons.loadout set 3101"}}]}}], '
                             'actions: [{label: {text: "Empty", color: "gray"}, width: 100, action: {type: "minecraft:run_command", command: "trigger weapons.loadout set 3020"}}, '
                             '{label: "Skill tree", width: 100, action: {type: "minecraft:run_command", command: "trigger weapons.tree set 301"}}]}}'],
    # the item of a piece of the struck block, as `with entity @s item` gives it
    "weapons:impact/crumbs": ['{id: "minecraft:grass_block", count: 1, components: {"minecraft:custom_data": {to: {}}}}', '{id: "minecraft:stone", count: 1}'],
    "weapons:impact/shake/turn": ['{x: 0.35d, y: -0.2d}', '{x: 0.0d, y: 0.0d}', '{x: -2.2d, y: 1.76d}'],
}
for name, cases in MACROS.items():
    for case in cases:
        try:
            functions[name].instantiate(TagParser.parseCompoundFully(case), dispatcher)
        except jpype.JException as error:
            fail(f"macro {name} with {case}: {error.getMessage()}")
print(f"macro functions: {sum(len(cases) for cases in MACROS.values())} instantiations of {len(MACROS)} functions")

# the weight of the blows (landryl/impact.py): its sounds are sounds of the game; the ground a
# blow heaves (landryl/ground_blocks.txt, the block tag weapons:ground) is what the game's block
# registry says now (tools/game/blocks.py: whole blocks a copy can stand in for), none of it
# is passable for the pack, and the cracks of a chipped block are textures of the game; the
# blocks an older version broke, still put back, are blocks of the game
from game.blocks import ground_blocks  # noqa: E402
from net.minecraft.core.registries import BuiltInRegistries  # noqa: E402
from landryl.impact import CHIP_TEXTURES, GROUND, LEGACY_BROKEN, SOUNDS  # noqa: E402

sounds = sorted({sound.name for powers in SOUNDS.values() for layers in powers.values() for sound in layers})
for sound in sounds:
    if not BuiltInRegistries.SOUND_EVENT.containsKey(Identifier.parse(sound)):
        fail(f"the game has no sound {sound} (landryl/impact.py SOUNDS)")
if list(GROUND) != ground_blocks():
    fail(f"landryl/ground_blocks.txt is not the ground of this version of the game: run tools/build_ground.py (in the file only: {sorted(set(GROUND) - set(ground_blocks()))[:8]}, missing from it: {sorted(set(ground_blocks()) - set(GROUND))[:8]})")
if set(json.loads((PACK / "data/weapons/tags/block/ground.json").read_text(encoding="utf-8"))["values"]) != {f"minecraft:{name}" for name in GROUND}:
    fail("the block tag weapons:ground is not the ground of landryl/impact.py")
for name in LEGACY_BROKEN:
    if not BuiltInRegistries.BLOCK.containsKey(Identifier.parse(name)):
        fail(f"the game has no block {name} (landryl/impact.py LEGACY_BROKEN)")
with zipfile.ZipFile(jvm.JAR) as game_jar:
    game_files = set(game_jar.namelist())
for texture in CHIP_TEXTURES:
    if f"assets/minecraft/textures/{texture.removeprefix('minecraft:')}.png" not in game_files:
        fail(f"the game has no texture {texture} (landryl/impact.py CHIP_TEXTURES)")
print(f"blows: {len(sounds)} sounds, {len(GROUND)} blocks of ground as the game's registry gives them, {len(CHIP_TEXTURES)} looks of a chipped block")

# the enemies an allied wild animal of Wild Call hunts by itself (landryl/monster_types.txt, the
# entity type tag weapons:monster) are what the game's entity registry calls a monster now
# (tools/game/mobs.py: the entity types whose MobCategory is MONSTER)
from game.mobs import monster_types  # noqa: E402
from landryl.nodes import MONSTERS  # noqa: E402

if list(MONSTERS) != monster_types():
    fail(f"landryl/monster_types.txt is not the monsters of this version of the game: run tools/build_monsters.py (in the file only: {sorted(set(MONSTERS) - set(monster_types()))[:8]}, missing from it: {sorted(set(monster_types()) - set(MONSTERS))[:8]})")
if set(json.loads((PACK / "data/weapons/tags/entity_type/monster.json").read_text(encoding="utf-8"))["values"]) != {f"minecraft:{name}" for name in MONSTERS}:
    fail("the entity type tag weapons:monster is not the monsters of landryl/nodes.py")
print(f"monsters: {len(MONSTERS)} entity types as the game's registry gives them")

# the charge of the ultimate (landryl/abilities.py CHARGE_SOUNDS): its sounds are sounds of the game
from landryl.abilities import CHARGE_SOUNDS  # noqa: E402

for moment, sound in CHARGE_SOUNDS.items():
    if not BuiltInRegistries.SOUND_EVENT.containsKey(Identifier.parse(sound[0])):
        fail(f"the game has no sound {sound[0]} (landryl/abilities.py CHARGE_SOUNDS, {moment})")
print(f"charge of the ultimate: {len(CHARGE_SOUNDS)} sounds known to the game")


# ---------------------------------------------------------------- data pack JSON
def decode(codec, file, what):
    result = codec.parse(ops, JsonParser.parseString(file.read_text(encoding="utf-8")))
    if result.error().isPresent():
        fail(f"{what} {file.name}: {result.error().get().message()}")
        return None
    return result.result().get()


predicates = [decode(LootItemCondition.DIRECT_CODEC, file, "predicate") for file in sorted((PACK / "data/weapons/predicate").glob("**/*.json"))]
modifiers = {file.stem: decode(LootItemFunctions.ROOT_CODEC, file, "item modifier") for file in sorted((PACK / "data/weapons/item_modifier/move").glob("*.json"))}
others = [decode(LootItemFunctions.ROOT_CODEC, file, "item modifier") for file in sorted((PACK / "data/weapons/item_modifier").glob("**/*.json"))]
tables = [decode(LootTable.DIRECT_CODEC, file, "loot table") for file in sorted((PACK / "data/weapons/loot_table").glob("**/*.json"))]
Dialog = jpype.JClass("net.minecraft.server.dialog.Dialog")
dialogs = [decode(Dialog.DIRECT_CODEC, file, "dialog") for file in sorted((PACK / "data").glob("*/dialog/**/*.json"))]
print(f"predicates: {len(predicates)}, item modifiers: {len(others)}, loot tables: {len(tables)}, dialogs: {len(dialogs)} decoded")


def holder(value):
    return value.value() if hasattr(value, "value") and not hasattr(value, "apply") else value


# hide and show on a real stack (the default components of the items are bound as the game does when it loads the registries)
from net.minecraft.core.registries import BuiltInRegistries
for pending in BuiltInRegistries.DATA_COMPONENT_INITIALIZERS.build(lookup):
    pending.apply()
stack = ItemStack(Items.CARROT_ON_A_STICK)
hidden = holder(modifiers["hide"]).apply(stack.copy(), None)
shown = holder(modifiers["show"]).apply(hidden.copy(), None)
staged = holder(modifiers["stage_2"]).apply(stack.copy(), None)
if hidden.get(DataComponents.CUSTOM_MODEL_DATA) is None or shown.get(DataComponents.CUSTOM_MODEL_DATA) is not None:
    fail("hide/show do not set and remove minecraft:custom_model_data")
print("hide:", hidden.get(DataComponents.CUSTOM_MODEL_DATA), "| show:", shown.get(DataComponents.CUSTOM_MODEL_DATA), "| stage_2:", staged.get(DataComponents.CUSTOM_MODEL_DATA))
# the left click of the first ability: a weapon is a piercing weapon (every left click a stab the
# server sees) that reaches nothing
styled = holder(decode(LootItemFunctions.ROOT_CODEC, PACK / "data/weapons/item_modifier/test_acies/style.json", "item modifier")).apply(stack.copy(), None)
reach = styled.get(DataComponents.ATTACK_RANGE)
if styled.get(DataComponents.PIERCING_WEAPON) is None or reach is None or reach.maxReach() != 0 or reach.maxCreativeReach() != 0:
    fail("a weapon's style does not make it a piercing weapon that reaches nothing (left click of the first ability)")
print("left click:", styled.get(DataComponents.PIERCING_WEAPON), reach)

# ---------------------------------------------------------------- item definitions
ClientBootstrap.bootstrap()
from net.minecraft.client.renderer.item import ConditionalItemModel, CuboidItemModelWrapper, EmptyModel, RangeSelectItemModel, SelectItemModel


def pick(model, item, context):
    """The model the definition draws for a stack in a display context (the game's own property classes)."""
    if isinstance(model, SelectItemModel.Unbaked):
        switch = model.unbakedSwitch()
        value = switch.property().get(item, None, None, 0, context)
        for case in switch.cases():
            if case.values().contains(value):
                return pick(case.model(), item, context)
        return pick(model.fallback().get(), item, context) if model.fallback().isPresent() else "<nothing>"
    if isinstance(model, ConditionalItemModel.Unbaked):
        return pick(model.onTrue() if model.property().get(item, None, None, 0, context) else model.onFalse(), item, context)
    if isinstance(model, RangeSelectItemModel.Unbaked):
        value = model.property().get(item, None, None, 0) * model.scale()
        below = [entry for entry in model.entries() if entry.threshold() <= value]
        if below:
            return pick(max(below, key=lambda entry: entry.threshold()).model(), item, context)
        return pick(model.fallback().get(), item, context) if model.fallback().isPresent() else "<nothing>"
    if isinstance(model, EmptyModel.Unbaked):
        return "<empty>"
    if isinstance(model, CuboidItemModelWrapper.Unbaked):
        return str(model.model())
    return f"<{type(model).__name__}>"


definitions = sorted((RESOURCES / "assets/weapons/items").glob("*.json"))
decoded = 0
for file in definitions:
    result = ClientItem.CODEC.parse(JsonOps.INSTANCE, JsonParser.parseString(file.read_text(encoding="utf-8")))
    if result.error().isPresent():
        fail(f"item definition {file.name}: {result.error().get().message()}")
        continue
    decoded += 1
    item = result.result().get()
    data = json.loads(file.read_text(encoding="utf-8"))
    if "hand_animation_on_swap" not in data:
        continue  # armour: only a model
    plain = str(data["model"]["fallback"]["model"])
    hold = f"weapons:hold/{file.stem}"
    if item.properties().handAnimationOnSwap():
        fail(f"{file.name}: the hand is lowered when the stack changes")
    checks = [
        (stack, ItemDisplayContext.FIRST_PERSON_RIGHT_HAND, plain), (stack, ItemDisplayContext.THIRD_PERSON_RIGHT_HAND, plain),
        (stack, ItemDisplayContext.GUI, plain), (stack, ItemDisplayContext.GROUND, plain), (stack, ItemDisplayContext.HEAD, hold),
        (hidden, ItemDisplayContext.FIRST_PERSON_RIGHT_HAND, "<empty>"), (hidden, ItemDisplayContext.FIRST_PERSON_LEFT_HAND, "<empty>"),
        (hidden, ItemDisplayContext.THIRD_PERSON_RIGHT_HAND, "<empty>"), (hidden, ItemDisplayContext.THIRD_PERSON_LEFT_HAND, "<empty>"),
        (hidden, ItemDisplayContext.GUI, plain), (hidden, ItemDisplayContext.GROUND, plain), (hidden, ItemDisplayContext.FIXED, plain),
        (hidden, ItemDisplayContext.HEAD, hold),
    ]
    stages = len(list((RESOURCES / "assets/weapons/models/hold").glob(f"{file.stem}_pull_*.json")))
    for number in range(stages + 1):
        wanted = hold + (f"_pull_{number}" if number else "")
        checks.append((holder(modifiers[f"stage_{number}"]).apply(stack.copy(), None), ItemDisplayContext.HEAD, wanted))
    for item_stack, context, wanted in checks:
        got = pick(item.model(), item_stack, context)
        if got.removeprefix("minecraft:") != wanted.removeprefix("minecraft:"):
            fail(f"{file.name}: {context} with {item_stack.get(DataComponents.CUSTOM_MODEL_DATA)} draws {got}, not {wanted}")
print(f"item definitions: {decoded} of {len(definitions)} decoded, model picked per display context and stack checked")

# ---------------------------------------------------------------- effects
shown_effects = set()
for file in sorted((PACK / "data/weapons/function").glob("**/*.mcfunction")):
    shown_effects.update(re.findall(r'"minecraft:item_model": "weapons:(vfx/[a-z0-9_]+)"', file.read_text(encoding="utf-8")))
frames_checked = 0
for name in sorted(shown_effects):
    file = RESOURCES / f"assets/weapons/items/{name}.json"
    if not file.is_file():
        fail(f"a function shows the effect {name}, which has no item definition")
        continue
    result = ClientItem.CODEC.parse(JsonOps.INSTANCE, JsonParser.parseString(file.read_text(encoding="utf-8")))
    if result.error().isPresent():
        fail(f"item definition {name}: {result.error().get().message()}")
        continue
    frame = 0
    while (PACK / f"data/weapons/item_modifier/vfx/frame_{frame}.json").is_file():
        modifier = holder(decode(LootItemFunctions.ROOT_CODEC, PACK / f"data/weapons/item_modifier/vfx/frame_{frame}.json", "item modifier"))
        drawn = pick(result.result().get().model(), modifier.apply(ItemStack(Items.STICK), None), ItemDisplayContext.FIXED)
        model_file = RESOURCES / f"assets/weapons/models/{drawn.removeprefix('weapons:')}.json"
        if not model_file.is_file():
            fail(f"effect {name}, frame {frame}: draws {drawn}, which is not a model of the pack")
            break
        if frame and drawn == previous:
            break  # past its last frame the effect keeps drawing it
        model = json.loads(model_file.read_text(encoding="utf-8"))
        CuboidModel.fromStream(StringReader(model_file.read_text(encoding="utf-8")))
        parent = json.loads((RESOURCES / f"assets/weapons/models/{model['parent'].removeprefix('weapons:')}.json").read_text(encoding="utf-8"))
        asked = {face["texture"][1:] for element in parent["elements"] for face in element["faces"].values()}
        if not asked <= set(model["textures"]):
            fail(f"model {drawn}: its parent draws the textures {sorted(asked)}, it gives {sorted(model['textures'])}")
        for texture in set(model["textures"].values()):
            if not (RESOURCES / f"assets/weapons/textures/{texture.removeprefix('weapons:')}.png").is_file():
                fail(f"model {drawn}: no texture {texture}")
        previous = drawn
        frame += 1
        frames_checked += 1
dots = 0
for particle in ("dust", "dust_color_transition"):
    for texture in json.loads((RESOURCES / f"assets/minecraft/particles/{particle}.json").read_text(encoding="utf-8"))["textures"]:
        dots += 1
        if not (RESOURCES / f"assets/weapons/textures/particle/{texture.removeprefix('weapons:')}.png").is_file():
            fail(f"particle {particle}: no texture {texture}")
print(f"effects: {len(shown_effects)} shown by functions, {frames_checked} frames drawn by a model with its textures; {dots} textures of the dust particles")

# ---------------------------------------------------------------- the 3D models of the things
def f32(value):
    """A number as the game holds it (a Java float)."""
    return struct.unpack("f", struct.pack("f", value))[0]


def faces_outside(model, width, height):
    """The faces of a model read by the game whose picture leaves a texture of that size, as
    the game finds out when it bakes the model: FaceBakery.computeMaterialTransparency asks
    SpriteContents.computeTransparency for the pixels from floor(min uv / 16 * size) to
    ceil(max uv / 16 * size), and NativeImage.computeTransparency throws for a rectangle that
    is not inside the image. A face without uv takes it from the place of its cube, so a cube
    that leaves the block (0 to 16) is outside too."""
    outside = []
    geometry = model.geometry()
    if geometry is None:
        return outside
    for number, element in enumerate(geometry.elements()):
        for direction, face in dict(element.faces()).items():
            uvs = face.uvs()
            if uvs is None:
                if min(element.from_().x(), element.from_().y(), element.from_().z()) < 0 or max(element.to().x(), element.to().y(), element.to().z()) > 16:
                    outside.append(f"cube {number}, {direction}: no uv on a cube that leaves the block")
                continue
            low_u, high_u = min(uvs.minU(), uvs.maxU()), max(uvs.minU(), uvs.maxU())
            low_v, high_v = min(uvs.minV(), uvs.maxV()), max(uvs.minV(), uvs.maxV())
            left, right = math.floor(f32(f32(low_u / 16.0) * width)), math.ceil(f32(f32(high_u / 16.0) * width))
            top, bottom = math.floor(f32(f32(low_v / 16.0) * height)), math.ceil(f32(f32(high_v / 16.0) * height))
            if left < 0 or top < 0 or right > width or bottom > height:
                outside.append(f"cube {number}, {direction}: pixels {left}..{right} x {top}..{bottom} of a texture {width} x {height}")
    return outside


def models_of(definition):
    """Every model an item definition can draw (the frames of a model: one for each range)."""
    found = []
    if isinstance(definition, dict):
        if definition.get("type") == "minecraft:model":
            found.append(definition["model"])
        for value in definition.values():
            found.extend(models_of(value))
    elif isinstance(definition, list):
        for value in definition:
            found.extend(models_of(value))
    return found


shown_things = set()
thing_frames = 0
for file in sorted((PACK / "data/weapons/function").glob("**/*.mcfunction")):
    shown_things.update(re.findall(r'"minecraft:item_model": "weapons:(thing/[a-z0-9_]+)"', file.read_text(encoding="utf-8")))
for name in sorted(shown_things):
    file = RESOURCES / f"assets/weapons/items/{name}.json"
    if not file.is_file():
        fail(f"a function shows the model {name}, which has no item definition")
        continue
    result = ClientItem.CODEC.parse(JsonOps.INSTANCE, JsonParser.parseString(file.read_text(encoding="utf-8")))
    if result.error().isPresent():
        fail(f"item definition {name}: {result.error().get().message()}")
        continue
    drawn = pick(result.result().get().model(), ItemStack(Items.STICK), ItemDisplayContext.NONE)
    frames = list(dict.fromkeys([drawn, *models_of(json.loads(file.read_text(encoding="utf-8")))]))
    for frame_model in frames:
        model_file = RESOURCES / f"assets/weapons/models/{frame_model.removeprefix('weapons:')}.json"
        if not model_file.is_file():
            fail(f"model {name}: draws {frame_model}, which is not a model of the pack")
            continue
        thing_frames += 1
        read = CuboidModel.fromStream(StringReader(model_file.read_text(encoding="utf-8")))
        for texture in set(json.loads(model_file.read_text(encoding="utf-8"))["textures"].values()):
            if texture.startswith("minecraft:"):
                # a texture of the game (the cracks of a chipped block): 16 x 16, checked above
                if texture not in CHIP_TEXTURES:
                    fail(f"model {frame_model}: the texture {texture} of the game is not one the pack is known to use")
                for face in faces_outside(read, 16, 16):
                    fail(f"model {frame_model}: a face leaves its texture, the game shows the missing model instead ({face})")
                continue
            texture_file = RESOURCES / f"assets/weapons/textures/{texture.removeprefix('weapons:')}.png"
            if not texture_file.is_file():
                fail(f"model {frame_model}: no texture {texture}")
                continue
            with Image.open(texture_file) as picture:
                for face in faces_outside(read, picture.width, picture.height):
                    fail(f"model {frame_model}: a face leaves its texture, the game shows the missing model instead ({face})")
for kind_file in sorted((RESOURCES / "assets/weapons/models/vfx/base").glob("*.json")):
    for face in faces_outside(CuboidModel.fromStream(StringReader(kind_file.read_text(encoding="utf-8"))), 16, 16):
        fail(f"model vfx/base/{kind_file.stem}: a face leaves its texture ({face})")
print(f"things: {len(shown_things)} 3D models shown by functions, {thing_frames} frames, each with its item definition, model and texture, no face outside its texture")

# ---------------------------------------------------------------- the HUD
from landryl.hud import SHADERS  # noqa: E402

FontDefinitionFile = jpype.JClass("net.minecraft.client.gui.font.FontManager$FontDefinitionFile")
glyph_counts = {}
for font_name in ("hud", "icons"):
    font_file = RESOURCES / f"assets/weapons/font/{font_name}.json"
    result = FontDefinitionFile.CODEC.parse(JsonOps.INSTANCE, JsonParser.parseString(font_file.read_text(encoding="utf-8")))
    if result.error().isPresent():
        fail(f"font weapons:{font_name}: {result.error().get().message()}")
    bitmaps = [provider for provider in json.loads(font_file.read_text(encoding="utf-8"))["providers"] if provider["type"] == "bitmap"]
    glyph_counts[font_name] = len(bitmaps)
    for provider in bitmaps:
        texture = RESOURCES / f"assets/weapons/textures/{provider['file'].removeprefix('weapons:')}"
        if not texture.is_file():
            fail(f"font weapons:{font_name}: no texture {provider['file']}")
            continue
        image = Image.open(texture).convert("RGBA")
        if not any(image.getpixel((image.width - 1, y))[3] for y in range(image.height)):
            fail(f"font weapons:{font_name}: {provider['file']} would be trimmed (its last column is empty)")
        # FontTexture: a glyph larger than an atlas page (256 x 256) is not drawn
        cell_width, cell_height = image.width // len(provider["chars"][0]), image.height // len(provider["chars"])
        if cell_width > 256 or cell_height > 256:
            fail(f"font weapons:{font_name}: {provider['file']} has glyphs of {cell_width} x {cell_height} px, larger than the game's font atlas (256 x 256)")
for shader_name, shader_parts in SHADERS.items():
    shader = (RESOURCES / f"assets/minecraft/shaders/core/{shader_name}").read_text(encoding="utf-8")
    for _, shader_part, _ in shader_parts:
        if shader_part not in shader:
            fail(f"the shader core/{shader_name} of the resource pack lacks a part of the HUD (landryl/hud.py)")
print(f"hud: fonts weapons:hud ({glyph_counts['hud']} glyphs) and weapons:icons ({glyph_counts['icons']}) decoded by the client with their textures, the HUD's parts in {' and '.join(f'core/{name}' for name in SHADERS)}")

# the hearts of a player are not drawn: the pack covers every heart sprite of the game jar but
# the mount's (vehicle_*) with a fully transparent image of the game's own size (landryl/hud.py
# HIDE_HEARTS); the health bar of the HUD is the health shown
HEART_PREFIX = "assets/minecraft/textures/gui/sprites/hud/heart/"
hidden_hearts = mount_hearts = 0
with zipfile.ZipFile(jvm.JAR) as game_jar:
    for name in sorted(game_files):
        if not name.startswith(HEART_PREFIX) or not name.endswith(".png"):
            continue
        sprite = name.rsplit("/", 1)[1]
        file = RESOURCES / name
        if sprite.startswith("vehicle_"):
            if file.is_file() and Image.open(file).convert("RGBA").getextrema()[3][1] == 0:
                fail(f"the mount's heart {sprite} was made transparent: it must stay drawn")
            mount_hearts += 1
            continue
        if not file.is_file():
            fail(f"the heart sprite {sprite} is not covered by the pack (landryl/hud.py HIDE_HEARTS)")
            continue
        with game_jar.open(name) as member:
            wanted_size = Image.open(member).size
        image = Image.open(file).convert("RGBA")
        if image.size != wanted_size:
            fail(f"the transparent heart {sprite} is {image.size[0]} x {image.size[1]} px, the game's own is {wanted_size[0]} x {wanted_size[1]}")
        if image.getextrema()[3][1] != 0:
            fail(f"the heart sprite {sprite} of the pack is not fully transparent")
            continue
        hidden_hearts += 1
if [name for name in game_files if name.startswith(HEART_PREFIX) and name.endswith(".mcmeta")]:
    fail("the game jar has .mcmeta files beside the heart sprites: the pack must cover them too (landryl/hud.py)")
if sorted((RESOURCES / HEART_PREFIX).glob("*.mcmeta")):
    fail("the resource pack has .mcmeta files beside the heart sprites: they would animate the transparent images")
# the health text over the hotbar is gone: the HUD's bar shows the health
if "weapons:health/show" in functions or "weapons:health/show" in called:
    fail("the health text over the hotbar is back (weapons:health/show)")
print(f"hearts: {hidden_hearts} player heart sprites written fully transparent, {mount_hearts} of the mount kept; no health text function")

# ---------------------------------------------------------------- hold models: the game's transform against landryl/hold.py
from landryl.hold import hold_model
from landryl.item_icon import ResourcePack

pack = ResourcePack(RESOURCES, jvm.JAR)
WEAPONS = {"test_acies": "acies", "test_gladius": "gladius", "test_gravis": "gravis", "test_hasta": "hasta", "test_telum": "telum", "false_orb_of_dominance": "focus"}
POINTS = [(0, 0, 8), (16, 16, 8), (8, 8, 8), (3.5, 12.25, 7.5), (16, 0, 0), (2, 9, 15)]
worst = 0.0
models = sorted((RESOURCES / "assets/weapons/models/hold").glob("*.json"))
for file in models:
    text = file.read_text(encoding="utf-8")
    model = CuboidModel.fromStream(StringReader(text))
    base = re.sub(r"(__[a-z]+)?(_pull_\d)?$", "", file.stem)
    if base not in WEAPONS:
        continue
    parent = re.sub(r"_pulling_\d$", "", json.loads(text)["parent"])
    expected = hold_model(pack, parent, WEAPONS[base])
    pose = PoseStack()
    pose.mulPose(Axis.YP.rotation(float(math.pi)))  # DisplayRenderer.ItemDisplayRenderer.submitInner
    model.transforms().head().apply(False, pose.last())  # ItemStackRenderState.LayerRenderState.applyTransform
    for point in POINTS:
        drawn = pose.last().pose().transformPosition(Vector3f(point[0] / 16, point[1] / 16, point[2] / 16))
        wanted = expected.place(point)
        worst = max(worst, abs(drawn.x() - wanted[0]), abs(drawn.y() - wanted[1]), abs(drawn.z() - wanted[2]))
print(f"hold models: {len(models)} read by the game; weapon space against landryl/hold.py: largest difference {worst:.5f} blocks")
if worst > 0.002:
    fail("the game does not put the hold models where landryl/hold.py says")

# ---------------------------------------------------------------- display poses: the game's matrices against landryl/moves.py
from landryl.moves import ANIMATIONS, MOVES, _placer

RAD = math.pi / 180
SAMPLES = [(0.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.5, 0.2), (0.3, 0.8, -0.1)]
worst = 0.0
checked = 0
for move in MOVES:
    text = (PACK / f"data/weapons/function/move/run/{move.name}.mcfunction").read_text(encoding="utf-8")
    frames = ANIMATIONS[move.animation or move.name]
    for tick, merged in re.findall(r"weapons\.move_t matches (\d+) run data merge entity \S+ \S+ \S+ (\{.*\})$", text, re.M):
        tick = int(tick)
        tag = TagParser.parseCompoundFully(merged)
        transformation = Transformation.EXTENDED_CODEC.parse(NbtOps.INSTANCE, tag.get("transformation")).result().get()
        duration = tag.getIntOr("interpolation_duration", -1)
        # the pose this step moves to, and the aim the function sets on the tick the display gets there
        reached = tick + duration if tick else 0
        state = frames.state(reached)
        aim = re.search(rf"weapons\.move_t matches (?:{reached}|\d+\.\.\d+) run data modify storage weapons:tmp lead merge value \{{yaw: (-?[\d.]+)f, pitch: (-?[\d.]+)f\}}", text)
        yaw, pitch = 0.0, 0.0
        for first, last, a, b in re.findall(r"weapons\.move_t matches (\d+)(?:\.\.(\d+))? run data modify storage weapons:tmp lead merge value \{yaw: (-?[\d.]+)f, pitch: (-?[\d.]+)f\}", text):
            if int(first) <= reached <= int(last or first):
                yaw, pitch = float(a), float(b)
        wanted_aim = tuple(round(value, 1) for value in frames.aim(min(reached, frames.end)))
        if abs(yaw - wanted_aim[0]) > 0.051 and abs((yaw - wanted_aim[0]) % 360) > 0.051 or abs(pitch - wanted_aim[1]) > 0.051:
            fail(f"{move.name} tick {reached}: aim {yaw} {pitch}, wanted {wanted_aim}")
        # DisplayRenderer.submit: orientation of a fixed display, then its transformation
        matrix = Matrix4f().rotate(Quaternionf().rotationYXZ(-RAD * yaw, RAD * pitch, 0.0)).mul(transformation.getMatrix())
        place = _placer(state)
        for sample in SAMPLES:
            drawn = matrix.transformPosition(Vector3f(*sample))
            wanted = place(sample)
            worst = max(worst, abs(drawn.x() - wanted[0]), abs(drawn.y() - wanted[1]), abs(drawn.z() - wanted[2]))
        checked += 1
print(f"display poses: {checked} steps of {len(MOVES)} moves; the game's matrices against landryl/moves.py: largest difference {worst:.4f} blocks")
if worst > 0.01:
    fail("the game does not put the display where the previews draw it")

# ---------------------------------------------------------------- the bow on the display against the bow in the hand
# The Telum moves hold the bow as the game holds it in first person (landryl/moves.py, numbers from
# tools/first_person.py): with the game's own transforms, the display at the end of a shot puts
# the model of the first bow where the right hand shows it.
hold_text = (RESOURCES / "assets/weapons/models/hold/test_telum.json").read_text(encoding="utf-8")
namespace, _, model_path = json.loads(hold_text)["parent"].rpartition(":")
source_text = pack.read(f"assets/{namespace or 'minecraft'}/models/{model_path}.json")
in_hand = CuboidModel.fromStream(StringReader(source_text.decode("utf-8") if isinstance(source_text, bytes) else source_text))
hand = PoseStack()
hand.translate(0.56, -0.52, -0.72)  # ItemInHandRenderer.applyItemArmTransform: the right hand, nothing in progress
in_hand.transforms().firstPersonRightHand().apply(False, hand.last())
text = (PACK / "data/weapons/function/move/run/telum_shot.mcfunction").read_text(encoding="utf-8")
last = re.findall(r"run data merge entity \S+ \S+ \S+ (\{.*\})$", text, re.M)[-1]
shown = Matrix4f(Transformation.EXTENDED_CODEC.parse(NbtOps.INSTANCE, TagParser.parseCompoundFully(last).get("transformation")).result().get().getMatrix())
item = PoseStack()
item.mulPose(Axis.YP.rotation(float(math.pi)))
CuboidModel.fromStream(StringReader(hold_text)).transforms().head().apply(False, item.last())
shown.mul(item.last().pose())
worst = 0.0
for point in [(0, 0, 8), (16, 0, 8), (16, 16, 8), (0, 16, 8), (8, 8, 7.5)]:
    corner = Vector3f(point[0] / 16, point[1] / 16, point[2] / 16)
    held, displayed = hand.last().pose().transformPosition(Vector3f(corner)), shown.transformPosition(Vector3f(corner))
    # the hand: blocks to the right, up, towards the player; the display: to the left, up, ahead
    worst = max(worst, abs(displayed.x() + held.x()), abs(displayed.y() - held.y()), abs(displayed.z() + held.z()))
print(f"the bow on the display at the end of a shot, against the bow in the hand in first person: largest difference {worst:.4f} blocks")
if worst > 0.01:
    fail("the display does not hold the bow where the hand does: tools/first_person.py gives the pose for landryl/moves.py")

print()
print("FAILURES:" if failures else "no failures", len(failures) or "")
sys.exit(1 if failures else 0)
