"""Runs functions of the built data pack on a small model of the world.

Commands are split into their arguments by the game's own command dispatcher (jvm.py) and NBT
is handled by the game's own tag, path and parser classes; what the commands do to entities,
scores and positions is modelled here, following the game's code where it matters (local
coordinates, selectors' volumes, what a failed command stores, what an unset score is).
Anything the model does not know raises SimError: nothing is skipped silently, apart from the
commands in NO_EFFECT (sounds, messages; of a particle the log keeps where it is drawn).

Not modelled: physics (nothing moves by itself: a case moves the entities; a falling block
stays where it is summoned), loot tables (but `loot ... mine` of a block the pack calls
ground, which gives the block's own item: the game's blocks are checked for that by
check_load.py), advancements, dialogs. Blocks: a floor of GROUND (bedrock: no blow of the
pack heaves it) under air, the solid blocks a case adds (World.solid), and the blocks a case
or a command sets (World.blocks).
"""
import json
import math
import random
import re
import zipfile
from dataclasses import dataclass, replace

from . import jvm

jvm.start()
import jpype  # noqa: E402
from com.google.gson import JsonParser  # noqa: E402
from com.mojang.brigadier import StringReader  # noqa: E402
from com.mojang.brigadier.tree import LiteralCommandNode  # noqa: E402
from com.mojang.serialization import Dynamic, JsonOps  # noqa: E402
from java.text import DecimalFormat, DecimalFormatSymbols  # noqa: E402
from java.util import Locale  # noqa: E402
from net.minecraft.commands import Commands  # noqa: E402
from net.minecraft.commands.arguments import NbtPathArgument  # noqa: E402
from net.minecraft.core.registries import BuiltInRegistries  # noqa: E402
from net.minecraft.nbt import ByteTag, CollectionTag, CompoundTag, DoubleTag, FloatTag, IntTag, ListTag, LongTag, NbtOps, NbtUtils, NumericTag, ShortTag, StringTag, TagParser  # noqa: E402
from net.minecraft.resources import Identifier  # noqa: E402
from net.minecraft.server.permissions import PermissionSet  # noqa: E402

PACK = jvm.PROJECT
NO_EFFECT = {"playsound", "particle", "title", "tellraw", "effect", "advancement", "stopsound"}
SIZES = {  # width, height, eye height
    "minecraft:player": (0.6, 1.8, 1.62), "minecraft:zombie": (0.6, 1.95, 1.74), "minecraft:armor_stand": (0.5, 1.975, 1.7775),
    "minecraft:marker": (0.0, 0.0, 0.0), "minecraft:item_display": (0.0, 0.0, 0.0), "minecraft:block_display": (0.0, 0.0, 0.0),
    "minecraft:interaction": (1.0, 1.0, 0.0), "minecraft:item": (0.25, 0.25, 0.0), "minecraft:mannequin": (0.6, 1.8, 1.62),
    "minecraft:wolf": (0.6, 0.85, 0.68), "minecraft:arrow": (0.5, 0.5, 0.13), "minecraft:falling_block": (0.98, 0.98, 0.0),
    "minecraft:fox": (0.6, 0.7, 0.4), "minecraft:tnt": (0.98, 0.98, 0.0), "minecraft:cow": (0.9, 1.4, 1.3),
}
NOT_ALIVE = {"minecraft:marker", "minecraft:item_display", "minecraft:block_display", "minecraft:interaction", "minecraft:item", "minecraft:arrow",
             "minecraft:falling_block", "minecraft:tnt"}
GROUND = "minecraft:bedrock"  # the floor, and the solid blocks a case adds
DECIMAL = DecimalFormat("#", DecimalFormatSymbols.getInstance(Locale.ROOT))
DECIMAL.setMaximumFractionDigits(15)
TAUNT = "weapons:taunt"  # damage type of a hit of no damage that makes an enemy turn on who dealt it

_lookup = jvm.registries()  # the game's, plus the pack's damage types and enchantments
_dispatcher = Commands(Commands.CommandSelection.DEDICATED, Commands.createValidationContext(_lookup)).getDispatcher()
_source = Commands.createCompilationContext(PermissionSet.ALL_PERMISSIONS)
_jar = zipfile.ZipFile(jvm.JAR)


class SimError(Exception):
    """The model cannot run something: a gap in the model or a mistake in the pack."""


class Fail(Exception):
    """A command failed, as commands may (no entity found, tag already there...)."""


class Return(Exception):
    def __init__(self, value):
        self.value = value


def snbt(text):
    return TagParser.create(NbtOps.INSTANCE).parseFully(text)


def path(text):
    return NbtPathArgument.nbtPath().parse(StringReader(text))


def id_of(text):
    return text if ":" in text else f"minecraft:{text}"


# the default states the model knows, for the tests of states the pack makes
BLOCK_DEFAULTS = {("minecraft:snow", "layers"): "1", ("minecraft:basalt", "axis"): "y"}
# the game's defaults of the states the pack tests on a tag of blocks, for a block a case set
# without them: a gate, a door or a trapdoor closed, a slab and stairs at the bottom
STATE_DEFAULTS = {"open": "false", "type": "bottom", "half": "bottom", "layers": "1"}


def _block_states(text):
    """A block "id[state=value,...]" as its id (a tag keeps its #) and its states."""
    name, _, states = text.partition("[")
    name = name if name.startswith("#") else id_of(name)
    found = {}
    for pair in states.rstrip("]").split(","):
        if pair.strip():
            state, value = pair.split("=")
            found[state.strip()] = value.strip()
    return name, found


def _states_hold(found, found_states, wanted_states):
    """Whether a block with its states (those a case set) has the states wanted; a state the
    case did not set has the game's default (BLOCK_DEFAULTS, STATE_DEFAULTS)."""
    for state, value in wanted_states.items():
        default = BLOCK_DEFAULTS.get((found, state), STATE_DEFAULTS.get(state))
        if state not in found_states and default is None:
            raise SimError(f"block {found}: the default of its state {state} is not modelled")
        if found_states.get(state, default) != value:
            return False
    return True


def _of_place(data):
    """Whether a loot condition looks only at a place (location_check), so that it needs no entity."""
    kind = id_of(data["condition"])
    if kind in ("minecraft:any_of", "minecraft:all_of"):
        return all(_of_place(term) for term in data["terms"])
    return kind == "minecraft:location_check"


def in_range(text, value):
    low, sep, high = text.partition("..")
    if not sep:
        return value == float(low)
    return (not low or value >= float(low)) and (not high or value <= float(high))


def split_top(text, separator=","):
    """Splits on the separator outside brackets, braces and quotes."""
    parts, depth, quote, current = [], 0, None, ""
    for char in text:
        if quote:
            current += char
            if char == quote:
                quote = None
            continue
        if char in "\"'":
            quote = char
        elif char in "[{":
            depth += 1
        elif char in "]}":
            depth -= 1
        if char == separator and depth == 0:
            parts.append(current.strip())
            current = ""
        else:
            current += char
    if current.strip():
        parts.append(current.strip())
    return parts


def parse(line):
    """The parts of a command as the game's parser splits them: (it is a literal, the name of
    the node, its text). SimError with the game's own message when the game cannot read it."""
    results = _dispatcher.parse(StringReader(line), _source)
    try:
        Commands.validateParseResults(results)
    except jpype.JException as error:
        raise SimError(f"the game cannot parse: {line}\n  {error.getMessage()}") from None
    found, context = [], results.getContext()
    while context is not None:
        for parsed in context.getNodes():
            node = parsed.getNode()
            found.append((isinstance(node, LiteralCommandNode), str(node.getName()), line[parsed.getRange().getStart():parsed.getRange().getEnd()]))
        context = context.getChild()
    return found


@dataclass(frozen=True)
class Context:
    executor: object
    pos: tuple
    rot: tuple  # yaw, pitch
    anchor: str = "feet"

    def anchored(self):
        if self.anchor == "eyes" and self.executor is not None:
            return (self.pos[0], self.pos[1] + self.executor.eye, self.pos[2])
        return self.pos


# item slots of a player that their data shows under equipment
EQUIPMENT = {"armor.head": "head", "armor.chest": "chest", "armor.legs": "legs", "armor.feet": "feet", "weapon.offhand": "offhand"}


class Entity:
    count = 0

    def __init__(self, kind, pos, rot=(0.0, 0.0), health=20.0):
        Entity.count += 1
        self.uid = f"entity-{Entity.count}"
        self.type = id_of(kind)
        self.width, self.height, self.eye = SIZES[self.type]
        self.pos, self.rot = tuple(float(v) for v in pos), tuple(float(v) for v in rot)
        self.tags = set()
        self.health, self.max_health = float(health), float(health)
        self.removed = False
        self.attacker = None
        self.target = None  # of an interaction entity: the player who right clicked it last
        self.nbt = CompoundTag()  # what data commands wrote
        self.items = {}
        self.modifiers = set()
        self.gamemode = "survival"
        self.sneaking = self.sprinting = self.flying = self.in_water = False
        self.on_ground = True
        self.selected = 0
        self.vehicle = None  # the entity it rides
        self.origin = None  # of a projectile of the game: who shot it
        self.attributes = {}  # base values a command set
        self.number = Entity.count  # its UUID is [number, 0, 0, 0]

    @property
    def living(self):
        return self.type not in NOT_ALIVE

    @property
    def alive(self):
        return not self.removed and (not self.living or self.health > 0)

    def box(self):
        half = self.width / 2
        return (self.pos[0] - half, self.pos[1], self.pos[2] - half, self.pos[0] + half, self.pos[1] + self.height, self.pos[2] + half)

    def slot(self, name):
        return f"hotbar.{self.selected}" if name == "weapon.mainhand" else name

    def __repr__(self):
        return f"<{self.type.split(':')[1]} {self.uid}>"


class World:
    def __init__(self, floor=64, seed=1):
        self.entities = []
        self.objectives = {}
        self.storage = {}
        self.tick = 0
        self.floor = floor  # blocks below this height are solid
        self.raining = False
        self.roofed = False  # no open sky anywhere
        self.light = 15  # the light level everywhere (location_check "light")
        # ticks of the overworld clock, what time_check and time query day (the day timeline)
        # read: midday (the model's sun stands still; a case sets it)
        self.daytime = 6000
        self.solid = set()  # more solid blocks (x, y, z)
        self.blocks = {}  # (x, y, z) → the block a case or a command set there
        self.random = random.Random(seed)
        self.log = []
        self.stubs = {}  # function name → callable(world, context) or None
        self.calls = {}  # function name → times run
        self.commands = 0
        self._functions, self._tokens, self._tags, self._json = {}, {}, {}, {}

    # ------------------------------------------------------------ files of the pack
    def function(self, name):
        if name not in self._functions:
            namespace, _, rest = name.partition(":")
            file = PACK / "data" / namespace / "function" / f"{rest}.mcfunction"
            if not file.is_file():
                raise SimError(f"function {name} does not exist")
            self._functions[name] = [line for line in file.read_text(encoding="utf-8").splitlines() if line.strip() and not line.startswith("#")]
        return self._functions[name]

    def data_file(self, kind, name):
        if (kind, name) not in self._json:
            namespace, _, rest = name.partition(":")
            file = PACK / "data" / namespace / kind / f"{rest}.json"
            if file.is_file():
                self._json[kind, name] = json.loads(file.read_text(encoding="utf-8"))
            else:
                entry = f"data/{namespace}/{kind}/{rest}.json"
                if entry not in _jar.namelist():
                    raise SimError(f"{kind} {name} does not exist")
                self._json[kind, name] = json.loads(_jar.read(entry))
        return self._json[kind, name]

    def type_tag(self, name):
        if name not in self._tags:
            found = set()
            for value in self.data_file("tags/entity_type", name)["values"]:
                value = value["id"] if isinstance(value, dict) else value
                found |= self.type_tag(id_of(value[1:])) if value.startswith("#") else {id_of(value)}
            self._tags[name] = found
        return self._tags[name]

    def tokens(self, line):
        if line not in self._tokens:
            self._tokens[line] = parse(line)
        return self._tokens[line]

    # ------------------------------------------------------------ blocks
    def block(self, pos):
        """The block at a position: the one set there, else GROUND below the floor and where
        a case made the world solid, else air."""
        place = (math.floor(pos[0]), math.floor(pos[1]), math.floor(pos[2]))
        if place in self.blocks:
            return self.blocks[place]
        return GROUND if place[1] < self.floor or place in self.solid else "minecraft:air"

    def block_tag(self, name):
        if ("block", name) not in self._tags:
            found = set()
            for value in self.data_file("tags/block", name)["values"]:
                value = value["id"] if isinstance(value, dict) else value
                found |= self.block_tag(id_of(value[1:])) if value.startswith("#") else {id_of(value)}
            self._tags["block", name] = found
        return self._tags["block", name]

    def block_is(self, pos, wanted):
        """Whether the block at a position is a block, or one of a tag (#name). A block is its
        id, with states when a case set them ("minecraft:snow[layers=3]"); a test of states
        knows the default states of BLOCK_DEFAULTS and STATE_DEFAULTS only."""
        if "{" in wanted:
            raise SimError(f"block {wanted}: data of blocks are not modelled")
        found, found_states = _block_states(self.block(pos))
        wanted, wanted_states = _block_states(wanted)
        if wanted.startswith("#"):
            if found not in self.block_tag(id_of(wanted[1:])):
                return False
        elif found != id_of(wanted):
            return False
        return _states_hold(found, found_states, wanted_states)

    def passable(self, pos):
        return self.block_is(pos, "#weapons:passable")

    # ------------------------------------------------------------ scores
    def objective(self, name):
        if name not in self.objectives:
            raise SimError(f"unknown scoreboard objective {name}")
        return self.objectives[name]

    @staticmethod
    def key(holder):
        return holder.uid if isinstance(holder, Entity) else holder

    def score(self, holder, objective):
        return self.objective(objective).get(self.key(holder))

    def set_score(self, holder, objective, value):
        value = (value + 2 ** 31) % 2 ** 32 - 2 ** 31
        self.objective(objective)[self.key(holder)] = value

    def holders(self, text, context, single=False):
        if text.startswith("@"):
            found = self.select(text, context)
            if single and len(found) != 1:
                raise Fail(f"{text}: {len(found)} entities")
            if not found:
                raise Fail(f"{text}: no entity")
            return found
        return [text]

    # ------------------------------------------------------------ selectors
    def select(self, text, context):
        match = re.fullmatch(r"@([aespnr])(?:\[(.*)\])?", text, re.S)
        if not match:
            raise SimError(f"selector {text}")
        kind, arguments = match.group(1), split_top(match.group(2) or "")
        if kind == "s":
            pool = [context.executor] if context.executor is not None else []
        elif kind == "a":
            pool = [e for e in self.entities if e.type == "minecraft:player" and not e.removed]
        elif kind == "e":
            pool = [e for e in self.entities if e.alive]
        else:
            raise SimError(f"selector {text}")
        limit, order, volume = None, None, {}
        for argument in arguments:
            name, _, value = argument.partition("=")
            name, value = name.strip(), value.strip()
            negated = value.startswith("!")
            wanted = value[1:] if negated else value
            if name == "type":
                types = self.type_tag(id_of(wanted[1:])) if wanted.startswith("#") else {id_of(wanted)}
                pool = [e for e in pool if (e.type in types) != negated]
            elif name == "tag":
                pool = [e for e in pool if (wanted in e.tags) != negated]
            elif name == "gamemode":
                pool = [e for e in pool if (e.gamemode == wanted) != negated]
            elif name == "predicate":
                pool = [e for e in pool if self.predicate(wanted, replace(context, executor=e, pos=e.pos)) != negated]
            elif name == "scores":
                for entry in split_top(value[1:-1]):
                    objective, _, wanted_range = entry.partition("=")
                    scores = self.objective(objective.strip())
                    pool = [e for e in pool if e.uid in scores and in_range(wanted_range.strip(), scores[e.uid])]
            elif name == "distance":
                pool = [e for e in pool if in_range(value, math.dist(e.pos, context.pos))]
            elif name == "x_rotation":
                pool = [e for e in pool if in_range(value, e.rot[1])]
            elif name in ("dx", "dy", "dz"):
                volume[name] = float(value)
            elif name == "limit":
                limit = int(value)
            elif name == "sort":
                order = value
            else:
                raise SimError(f"selector argument {name} in {text}")
        if volume:
            low, high = [], []
            for axis, name in enumerate(("dx", "dy", "dz")):
                size = volume.get(name, 0.0)
                low.append(context.pos[axis] + min(size, 0.0))
                high.append(context.pos[axis] + max(size, 0.0) + 1.0)

            def touches(entity):
                box = entity.box()
                return all(box[axis] < high[axis] and box[axis + 3] > low[axis] for axis in range(3))

            pool = [e for e in pool if touches(e)]
        if order == "nearest":
            pool = sorted(pool, key=lambda e: math.dist(e.pos, context.pos))
        elif order == "random":
            pool = self.random.sample(pool, len(pool))
        elif order not in (None, "arbitrary"):
            raise SimError(f"sort={order}")
        return pool[:limit] if limit is not None else pool

    # ------------------------------------------------------------ positions
    @staticmethod
    def local(context, left, up, forwards):
        """LocalCoordinates.getPosition."""
        yaw, pitch = context.rot
        f, g = math.cos(math.radians(yaw + 90)), math.sin(math.radians(yaw + 90))
        h, i = math.cos(math.radians(-pitch)), math.sin(math.radians(-pitch))
        j, k = math.cos(math.radians(-pitch + 90)), math.sin(math.radians(-pitch + 90))
        ahead, above = (f * h, i, g * h), (f * j, k, g * j)
        side = (-(ahead[1] * above[2] - ahead[2] * above[1]), -(ahead[2] * above[0] - ahead[0] * above[2]), -(ahead[0] * above[1] - ahead[1] * above[0]))
        origin = context.anchored()
        return tuple(origin[n] + ahead[n] * forwards + above[n] * up + side[n] * left for n in range(3))

    def position(self, text, context):
        parts = text.split()
        if parts[0].startswith("^"):
            return self.local(context, *(float(part[1:] or 0) for part in parts))
        found = []
        for axis, part in enumerate(parts):
            if part.startswith("~"):
                found.append(context.pos[axis] + float(part[1:] or 0))
            else:
                found.append(float(part) + (0.5 if axis != 1 and "." not in part else 0.0))
        return tuple(found)

    @staticmethod
    def rotation(text, context):
        yaw, pitch = text.split()
        return tuple(context.rot[n] + float(part[1:] or 0) if part.startswith("~") else float(part) for n, part in enumerate((yaw, pitch)))

    @staticmethod
    def look(origin, target):
        dx, dy, dz = (target[n] - origin[n] for n in range(3))
        yaw = math.degrees(math.atan2(dz, dx)) - 90
        pitch = -math.degrees(math.atan2(dy, math.hypot(dx, dz)))
        return ((yaw + 180) % 360 - 180, (pitch + 180) % 360 - 180)

    @staticmethod
    def anchor_of(entity, anchor):
        return (entity.pos[0], entity.pos[1] + (entity.eye if anchor == "eyes" else 0.0), entity.pos[2])

    # ------------------------------------------------------------ NBT
    def entity_tag(self, entity):
        tag = entity.nbt.copy()
        tag.put("Pos", snbt(f"[{entity.pos[0]}d, {entity.pos[1]}d, {entity.pos[2]}d]"))
        tag.put("Rotation", snbt(f"[{entity.rot[0]}f, {entity.rot[1]}f]"))
        if entity.living:
            tag.put("Health", FloatTag.valueOf(entity.health))
            tag.put("OnGround", ByteTag.valueOf(entity.on_ground))
            if not tag.contains("Motion"):
                tag.put("Motion", snbt("[0.0d, 0.0d, 0.0d]"))
        tag.put("UUID", snbt(f"[I; {entity.number}, 0, 0, 0]"))
        if entity.type == "minecraft:item" and entity.items.get("contents"):
            tag.put("Item", self.item_tag(entity.items["contents"]))
        if entity.type == "minecraft:player":
            tag.putInt("SelectedItemSlot", entity.selected)
            held = entity.items.get(entity.slot("weapon.mainhand"))
            if held:
                tag.put("SelectedItem", self.item_tag(held))
            worn = CompoundTag()
            for slot, part in EQUIPMENT.items():
                if slot in entity.items:
                    worn.put(part, self.item_tag(entity.items[slot]))
            if not worn.isEmpty():
                tag.put("equipment", worn)
        return tag

    @staticmethod
    def item_tag(item):
        tag = CompoundTag()
        tag.putString("id", item["id"])
        tag.putInt("count", 1)
        components = CompoundTag()
        for name, value in item["components"].items():
            components.put(name, value)
        tag.put("components", components)
        return tag

    def root(self, kind, name, context):
        if kind == "storage":
            return self.storage.setdefault(name, CompoundTag()), None
        entities = self.select(name, context)
        if len(entities) != 1:
            raise Fail(f"{name}: {len(entities)} entities")
        return self.entity_tag(entities[0]), entities[0]

    def write_back(self, entity, tag):
        if entity is None:
            return
        if entity.type == "minecraft:player":
            raise SimError("data commands cannot change a player")
        if tag.contains("Health"):
            entity.health = float(tag.getFloatOr("Health", 0.0))
        # a data command that wrote where the entity is or looks moves or turns it
        if tag.contains("Pos"):
            placed = tuple(float(tag.getListOrEmpty("Pos").getDoubleOr(axis, 0.0)) for axis in range(3))
            if max(abs(a - b) for a, b in zip(placed, entity.pos)) > 1e-4:
                entity.pos = placed
        if tag.contains("Rotation"):
            turned = tuple(float(tag.getListOrEmpty("Rotation").getFloatOr(axis, 0.0)) for axis in range(2))
            if max(abs(a - b) for a, b in zip(turned, entity.rot)) > 1e-4:
                entity.rot = turned
        for name in ("Pos", "Rotation", "Health"):
            tag.remove(name)
        # a neutral mob (a wolf) reads angry_at whenever its data is set, and turns on that
        # entity (NeutralMob.readPersistentAngerSaveData)
        if tag.contains("angry_at"):
            uuid = str(tag.get("angry_at").toString()).replace(" ", "")
            found = [other for other in self.entities if other.alive and f"[I;{other.number},0,0,0]" == uuid]
            angry = found[0] if found else None
            if getattr(entity, "target", None) is not angry:
                self.log.append((self.tick, "anger", entity, angry))
            entity.target = angry
        entity.nbt = tag
        self.log.append((self.tick, "nbt", entity, str(tag.toString())))

    @staticmethod
    def number(tag, scale=1.0):
        if isinstance(tag, NumericTag):
            return math.floor(float(tag.doubleValue()) * scale)
        if isinstance(tag, CollectionTag):
            return int(tag.size())
        if isinstance(tag, CompoundTag):
            return int(tag.size())
        if isinstance(tag, StringTag):
            return len(str(tag.value()))
        raise SimError(f"data get of {tag}")

    @staticmethod
    def stringify(tag):
        """MacroFunction.stringify."""
        if isinstance(tag, (FloatTag, DoubleTag)):
            return str(DECIMAL.format(jpype.JDouble(float(tag.doubleValue()))))
        if isinstance(tag, StringTag):
            return str(tag.value())
        return str(tag.toString())

    @staticmethod
    def found(nbt_path, tag):
        try:
            return list(nbt_path.get(tag))
        except jpype.JException as error:
            raise Fail(str(error.getMessage())) from None

    def argument(self, function, arguments, key):
        if not arguments.contains(key):
            raise SimError(f"{function}: no macro argument {key}")
        return self.stringify(arguments.get(key))

    # ------------------------------------------------------------ items
    def apply_modifier(self, item, name):
        data = self.data_file("item_modifier", name)
        for function in data if isinstance(data, list) else [data]:
            kind = id_of(function["function"])
            if kind == "minecraft:set_components":
                for component, value in function["components"].items():
                    if component.startswith("!"):
                        item["components"].pop(id_of(component[1:]), None)
                    else:
                        element = JsonParser.parseString(json.dumps(value))
                        item["components"][id_of(component)] = Dynamic.convert(JsonOps.INSTANCE, NbtOps.INSTANCE, element)
            elif kind == "minecraft:set_custom_data":
                current = item["components"].get("minecraft:custom_data") or CompoundTag()
                item["components"]["minecraft:custom_data"] = current.copy().merge(snbt(function["tag"]))
            elif kind == "minecraft:copy_custom_data":
                # CopyCustomDataFunction: a source path that finds nothing leaves the item as it is
                if function["source"].get("type") != "minecraft:storage":
                    raise SimError(f"copy_custom_data from {function['source']} ({name})")
                source = self.storage.get(id_of(function["source"]["source"])) or CompoundTag()
                data = (item["components"].get("minecraft:custom_data") or CompoundTag()).copy()
                for operation in function["ops"]:
                    if operation["op"] != "replace":
                        raise SimError(f"copy_custom_data {operation['op']} ({name})")
                    try:
                        values = list(path(operation["source"]).get(source))
                    except jpype.JException:
                        continue
                    path(operation["target"]).set(data, values[-1].copy())
                item["components"]["minecraft:custom_data"] = data
            else:
                raise SimError(f"item modifier function {kind} ({name})")

    def item_matches(self, item, predicate):
        if item is None:
            return False
        match = re.fullmatch(r"([^\[]+)(?:\[(.*)\])?", predicate, re.S)
        if match.group(1) != "*" and id_of(match.group(1)) != item["id"]:
            return False
        for test in split_top(match.group(2) or ""):
            name, operator, value = re.fullmatch(r"([^=~]+)(?:([=~])(.*))?", test, re.S).groups()
            present = item["components"].get(id_of(name.strip()))
            if present is None:
                return False
            if operator == "=" and not self.same_component(id_of(name.strip()), snbt(value), present):
                return False
            if operator == "~":
                if id_of(name.strip()) == "minecraft:enchantments":
                    # each entry names an enchantment the item must have
                    if not all(present.contains(str(entry.getStringOr("enchantments", ""))) for entry in snbt(f"{{all: {value}}}").getListOrEmpty("all")):
                        return False
                    continue
                if id_of(name.strip()) != "minecraft:custom_data":
                    raise SimError(f"item sub-predicate {test}")
                if not NbtUtils.compareNbt(snbt(value), present, True):
                    return False
        return True

    @staticmethod
    def same_component(name, wanted, present):
        """Whether a component of an item is the value of a test name=value, compared as the
        game compares them (ItemPredicateArgument): both decoded by the codec of the component,
        so two ways to write a value (a list of bytes, an array of bytes) are the same."""
        kind = BuiltInRegistries.DATA_COMPONENT_TYPE.getValue(Identifier.parse(name))
        if kind is None:
            raise SimError(f"item component {name}")
        ops = _lookup.createSerializationContext(NbtOps.INSTANCE)
        decoded = [kind.codecOrThrow().parse(ops, tag) for tag in (wanted, present)]
        for result in decoded:
            if result.error().isPresent():
                raise SimError(f"item component {name}: {result.error().get().message()}")
        return bool(decoded[0].result().get().equals(decoded[1].result().get()))

    # ------------------------------------------------------------ running
    def run(self, name, context, arguments=None):
        """Runs a function; returns what it returned, None when it returned nothing."""
        self.calls[name] = self.calls.get(name, 0) + 1
        if name.startswith("weapons:move/start/"):
            self.log.append((self.tick, "move", context.executor, name.rsplit("/", 1)[1]))
        if name in self.stubs:
            stub = self.stubs[name]
            return stub(self, context) if stub else None
        try:
            for line in self.function(name):
                if line.startswith("$"):
                    if arguments is None:
                        raise SimError(f"{name} needs arguments")
                    line = re.sub(r"\$\(([A-Za-z0-9_]+)\)", lambda m: self.argument(name, arguments, m.group(1)), line[1:])
                try:
                    self.command(self.tokens(line), 0, context)
                except Fail:
                    pass
                except SimError as error:
                    raise SimError(f"{error}\n  in {name}: {line[:200]}") from None
        except Return as returned:
            return returned.value
        return None

    def command(self, tokens, index, context):
        """Runs the command starting at a token; returns its result, raises Fail when it fails."""
        self.commands += 1
        name = tokens[index][1]
        if name in NO_EFFECT:
            if name == "particle" and index + 2 < len(tokens):
                self.log.append((self.tick, "particle", None, self.position(tokens[index + 2][2], context)))
            if name == "tellraw" and index + 2 < len(tokens):
                # the text, as written, for the cases that read what a chat panel shows
                self.log.append((self.tick, "tellraw", context.executor, tokens[index + 2][2]))
            return 1
        handler = getattr(self, f"_{name}", None)
        if handler is None:
            raise SimError(f"command {name}")
        return handler(tokens, index + 1, context)

    # --- execute
    def _execute(self, t, i, context, stores=()):
        while True:
            if i >= len(t):
                raise SimError("execute without a command or a condition")
            name = t[i][1]
            if name == "run":
                try:
                    result = self.command(t, i + 1, context)
                except Fail:
                    self.store(stores, context, 0, False)
                    raise
                if result is None:
                    if stores:
                        raise SimError("store of a function that returns nothing")
                    return None
                self.store(stores, context, result, True)
                return result
            if name in ("if", "unless"):
                count, i = self.condition(t, i + 1, context)
                passed = (count > 0) == (name == "if")
                if i >= len(t):  # the condition ends the command: it is the result
                    result = (count if name == "if" else 1) if passed else 0
                    self.store(stores, context, result, passed)
                    if not passed:
                        raise Fail("condition")
                    return result
                if not passed:
                    return 0
                continue
            if name == "store":
                what, where = t[i + 1][1], t[i + 2][1]
                if where == "score":
                    stores = (*stores, (what, "score", t[i + 3][2], t[i + 4][2]))
                    i += 5
                elif where in ("storage", "entity"):
                    stores = (*stores, (what, where, t[i + 3][2], t[i + 4][2], t[i + 5][1], float(t[i + 6][2])))
                    i += 7
                else:
                    raise SimError(f"store {where}")
                continue
            branches, i = self.branches(t, i, context)
            last = 0
            for branch in branches:
                last = self._execute(t, i, branch, stores)
            return last

    def store(self, stores, context, result, success):
        for entry in stores:
            value = result if entry[0] == "result" else int(success)
            if entry[1] == "score":
                for holder in self.holders(entry[2], context):
                    self.set_score(holder, entry[3], value)
                continue
            kind, scale = entry[4], entry[5]
            scaled = value * scale
            made = {"byte": lambda: ByteTag.valueOf(jpype.JByte(int(scaled))), "short": lambda: ShortTag.valueOf(jpype.JShort(int(scaled))),
                    "int": lambda: IntTag.valueOf(int(scaled)), "long": lambda: LongTag.valueOf(int(scaled)),
                    "float": lambda: FloatTag.valueOf(scaled), "double": lambda: DoubleTag.valueOf(scaled)}[kind]()
            tag, entity = self.root(entry[1], entry[2], context)
            path(entry[3]).set(tag, made)
            self.write_back(entity, tag)

    def branches(self, t, i, context):
        """The contexts one modifier subcommand gives, and the index after it."""
        name = t[i][1]
        if name == "as":
            return [replace(context, executor=e) for e in self.select(t[i + 1][2], context)], i + 2
        if name == "at":
            return [replace(context, pos=e.pos, rot=e.rot) for e in self.select(t[i + 1][2], context)], i + 2
        if name == "positioned":
            if t[i + 1][1] == "as":
                return [replace(context, pos=e.pos) for e in self.select(t[i + 2][2], context)], i + 3
            return [replace(context, pos=self.position(t[i + 1][2], context), anchor="feet")], i + 2
        if name == "rotated":
            if t[i + 1][1] == "as":
                return [replace(context, rot=e.rot) for e in self.select(t[i + 2][2], context)], i + 3
            return [replace(context, rot=self.rotation(t[i + 1][2], context))], i + 2
        if name == "facing":
            if t[i + 1][1] == "entity":
                return [replace(context, rot=self.look(context.anchored(), self.anchor_of(e, t[i + 3][2]))) for e in self.select(t[i + 2][2], context)], i + 4
            return [replace(context, rot=self.look(context.anchored(), self.position(t[i + 1][2], context)))], i + 2
        if name == "anchored":
            return [replace(context, anchor=t[i + 1][2])], i + 2
        if name == "on":
            relation = t[i + 1][1]
            if relation == "passengers":
                return [replace(context, executor=e) for e in self.entities if e.vehicle is context.executor and e.alive], i + 2
            if relation not in ("attacker", "target", "vehicle", "origin"):
                raise SimError(f"on {relation}")
            other = getattr(context.executor, relation) if context.executor is not None else None
            return ([replace(context, executor=other)] if other is not None and other.alive else []), i + 2
        if name == "align":
            return [replace(context, pos=tuple(float(math.floor(value)) if "xyz"[axis] in t[i + 1][2] else value for axis, value in enumerate(context.pos)))], i + 2
        if name == "summon":
            entity = Entity(t[i + 1][2], context.pos)
            self.entities.append(entity)
            self.log.append((self.tick, "summon", entity, context.pos))
            return [replace(context, executor=entity)], i + 2
        raise SimError(f"execute {name}")

    def condition(self, t, i, context):
        """How many things a condition matches, and the index after it."""
        name = t[i][1]
        if name == "score":
            holder = self.holders(t[i + 1][2], context, single=True)[0]
            value = self.score(holder, t[i + 2][2])
            if t[i + 3][1] == "matches":
                return int(value is not None and in_range(t[i + 4][2], value)), i + 5
            other = self.score(self.holders(t[i + 4][2], context, single=True)[0], t[i + 5][2])
            if value is None or other is None:
                return 0, i + 6
            return int({"<": value < other, "<=": value <= other, "=": value == other, ">=": value >= other, ">": value > other}[t[i + 3][1]]), i + 6
        if name == "entity":
            return len(self.select(t[i + 1][2], context)), i + 2
        if name == "predicate":
            return int(self.predicate(t[i + 1][2], context)), i + 2
        if name == "function":
            returned = self.run(t[i + 1][2], context)
            return int(returned is not None and returned != 0), i + 2
        if name == "items":
            if t[i + 1][1] != "entity":
                raise SimError("items of a block")
            found = sum(self.item_matches(e.items.get(e.slot(t[i + 3][2])), t[i + 4][2]) for e in self.select(t[i + 2][2], context))
            return found, i + 5
        if name == "data":
            try:
                tag, _ = self.root(t[i + 1][1], t[i + 2][2], context)
            except Fail:
                return 0, i + 4
            return int(path(t[i + 3][2]).countMatching(tag)), i + 4
        if name == "block":
            return int(self.block_is(self.position(t[i + 1][2], context), t[i + 2][2])), i + 3
        raise SimError(f"condition {name}")

    def predicate(self, name, context):
        data = self.data_file("predicate", name)
        if context.executor is None and not _of_place(data):
            raise SimError(f"predicate {name} without an entity")
        return self.holds(data, context.executor, name, context.pos)

    def holds(self, data, entity, name, pos):
        """Whether a loot condition holds for an entity, at a position (where a location_check
        looks)."""
        kind = id_of(data["condition"])
        if kind in ("minecraft:any_of", "minecraft:all_of"):
            return (any if kind == "minecraft:any_of" else all)(self.holds(term, entity, name, pos) for term in data["terms"])
        if kind == "minecraft:weather_check":
            return self.raining == data["raining"]
        if kind == "minecraft:time_check":
            if id_of(data["clock"]) != "minecraft:overworld":
                raise SimError(f"predicate {name}: clock {data['clock']}")
            value = data["value"]
            time = self.daytime % data["period"] if "period" in data else self.daytime
            if isinstance(value, dict):
                return value.get("min", -math.inf) <= time <= value.get("max", math.inf)
            return time == value
        if kind == "minecraft:location_check":
            tests = data["predicate"]
            if not set(tests) <= {"can_see_sky", "light", "block"} or set(data) - {"condition", "predicate"}:
                raise SimError(f"predicate {name}: location {data}")
            if "block" in tests:
                wanted = tests["block"]
                if set(wanted) - {"blocks", "state"}:
                    raise SimError(f"predicate {name}: block {wanted}")
                found, found_states = _block_states(self.block(pos))
                blocks = wanted["blocks"]
                if isinstance(blocks, str):
                    blocks = self.block_tag(id_of(blocks[1:])) if blocks.startswith("#") else {id_of(blocks)}
                else:
                    blocks = {id_of(block) for block in blocks}
                if found not in blocks or not _states_hold(found, found_states, wanted.get("state", {})):
                    return False
            if "can_see_sky" in tests and (not self.roofed) != tests["can_see_sky"]:
                return False
            if "light" in tests:
                wanted = tests["light"]["light"]
                if isinstance(wanted, dict):
                    if "min" in wanted and self.light < wanted["min"]:
                        return False
                    if "max" in wanted and self.light > wanted["max"]:
                        return False
                elif self.light != wanted:
                    return False
            return True
        if kind != "minecraft:entity_properties" or not set(data["predicate"]) <= {"flags", "vehicle"}:
            raise SimError(f"predicate {name}")
        if "vehicle" in data["predicate"] and (entity.vehicle is None or not entity.vehicle.alive):
            return False
        state = {"is_sneaking": entity.sneaking, "is_sprinting": entity.sprinting, "is_on_ground": entity.on_ground,
                 "is_flying": entity.flying, "is_in_water": entity.in_water}
        return all(state[flag] == wanted for flag, wanted in data["predicate"].get("flags", {}).items())

    # --- commands
    def _function(self, t, i, context):
        arguments = None
        if i + 1 < len(t):
            if t[i + 1][1] == "with":
                tag, _ = self.root(t[i + 2][1], t[i + 3][2], context)
                arguments = self.found(path(t[i + 4][2]), tag)[0] if i + 4 < len(t) else tag
            else:
                arguments = snbt(t[i + 1][2])
        return self.run(t[i][2], context, arguments)

    def _return(self, t, i, context):
        if t[i][1] == "fail":
            raise Return(0)
        if t[i][1] == "run":
            try:
                result = self.command(t, i + 1, context)
            except Fail:
                result = 0
            raise Return(result or 0)
        raise Return(int(t[i][2]))

    def _scoreboard(self, t, i, context):
        if t[i][1] == "objectives":
            if t[i + 1][1] == "modify":
                # the name and the look of an objective: the model world keeps only the scores
                if t[i + 2][2] not in self.objectives:
                    raise Fail("no such objective")
                return 1
            if t[i + 1][1] != "add":
                raise SimError(f"scoreboard objectives {t[i + 1][1]}")
            if t[i + 2][2] in self.objectives:
                raise Fail("objective exists")
            self.objectives[t[i + 2][2]] = {}
            return 1
        action = t[i + 1][1]
        if action == "get":
            value = self.score(self.holders(t[i + 2][2], context, single=True)[0], t[i + 3][2])
            if value is None:
                raise Fail("no score")
            return value
        holders = self.holders(t[i + 2][2], context)
        if action == "reset":
            for holder in holders:
                for name in ([t[i + 3][2]] if i + 3 < len(t) else list(self.objectives)):
                    self.objective(name).pop(self.key(holder), None)
            return len(holders)
        objective = t[i + 3][2]
        if action in ("set", "add", "remove"):
            amount = int(t[i + 4][2])
            for holder in holders:
                current = self.score(holder, objective) or 0
                self.set_score(holder, objective, {"set": amount, "add": current + amount, "remove": current - amount}[action])
            return len(holders)
        if action == "operation":
            operation, sources = t[i + 4][2], self.holders(t[i + 5][2], context)
            for holder in holders:
                for other in sources:
                    a, b = self.score(holder, objective) or 0, self.score(other, t[i + 6][2]) or 0
                    if operation in ("/=", "%=") and b == 0:
                        raise Fail("division by zero")
                    if operation == "><":
                        self.set_score(other, t[i + 6][2], a)
                    self.set_score(holder, objective, {
                        "=": b, "+=": a + b, "-=": a - b, "*=": a * b, "/=": a // b if b else 0, "%=": a % b if b else 0,
                        "<": min(a, b), ">": max(a, b), "><": b}[operation])
                    self.set_score(other, t[i + 6][2], self.score(other, t[i + 6][2]) or 0)
            return len(holders)
        raise SimError(f"scoreboard players {action}")

    def _tag(self, t, i, context):
        entities, action, name = self.select(t[i][2], context), t[i + 1][1], t[i + 2][2]
        changed = 0
        for entity in entities:
            if action == "add" and name not in entity.tags:
                entity.tags.add(name)
                changed += 1
            elif action == "remove" and name in entity.tags:
                entity.tags.remove(name)
                changed += 1
        if not changed:
            raise Fail("tag")
        return changed

    def _kill(self, t, i, context):
        entities = self.select(t[i][2], context)
        for entity in entities:
            entity.removed = True
            self.log.append((self.tick, "kill", entity, None))
        self.entities = [e for e in self.entities if not e.removed]
        if not entities:
            raise Fail("kill")
        return len(entities)

    def _tp(self, t, i, context):
        """TeleportCommand (Entity.teleport): the teleported entity gets off what it rides
        first (only a teleport "as a passenger" keeps it on); its own passengers are
        teleported with it and keep riding (calculatePassengerTransition: the destination
        plus their offset from it)."""
        entities = self.select(t[i][2], context)
        if not entities:
            raise Fail("tp")
        where = self.position(t[i + 1][2], context)
        for entity in entities:
            rot = entity.rot
            if i + 2 < len(t) and t[i + 2][1] == "rotation":
                rot = self.rotation(t[i + 2][2], context)
            before = entity.pos
            entity.vehicle = None
            for rider in self.entities:
                if rider.vehicle is entity and rider.alive:
                    rider.pos = tuple(r + w - b for r, w, b in zip(rider.pos, where, before))
            entity.pos = where
            if i + 2 < len(t) and t[i + 2][1] == "facing":
                target = self.select(t[i + 4][2], context)
                if len(target) != 1:
                    raise Fail("facing")
                anchor = t[i + 5][2] if i + 5 < len(t) else "feet"
                origin = self.anchor_of(entity, context.anchor)
                rot = self.look(origin, self.anchor_of(target[0], anchor))
            entity.rot = ((rot[0] + 180) % 360 - 180, max(-90.0, min(90.0, rot[1])))
            self.log.append((self.tick, "tp", entity, (before, entity.pos, entity.rot)))
        return len(entities)

    def _data(self, t, i, context):
        action, kind, name = t[i][1], t[i + 1][1], t[i + 2][2]
        tag, entity = self.root(kind, name, context)
        if action == "get":
            if i + 3 >= len(t):
                return self.number(tag)
            found = self.found(path(t[i + 3][2]), tag)
            if len(found) != 1:
                raise Fail("data get")
            return self.number(found[0], float(t[i + 4][2]) if i + 4 < len(t) else 1.0)
        if action == "merge":
            tag.merge(snbt(t[i + 3][2]))
            self.write_back(entity, tag)
            return 1
        if action == "remove":
            removed = int(path(t[i + 3][2]).remove(tag))
            self.write_back(entity, tag)
            if not removed:
                raise Fail("data remove")
            return removed
        if action == "modify":
            target, how = path(t[i + 3][2]), t[i + 4][1]
            j = i + 6 if how == "insert" else i + 5
            source = t[j][1]
            if source == "value":
                values = [snbt(t[j + 1][2])]
            elif source == "from":
                other, _ = self.root(t[j + 1][1], t[j + 2][2], context)
                values = self.found(path(t[j + 3][2]), other) if j + 3 < len(t) else [other]
            else:
                raise SimError(f"data modify ... {source}")
            try:
                if how == "set":
                    # the game: a set that changes nothing fails (data.modify.failed)
                    if not target.set(tag, values[-1].copy()):
                        raise Fail("nothing changed")
                elif how == "merge":
                    for found in target.getOrCreate(tag, lambda: CompoundTag()):
                        for value in values:
                            found.merge(value)
                elif how in ("append", "prepend", "insert"):
                    for found in target.getOrCreate(tag, lambda: ListTag()):
                        for offset, value in enumerate(values):
                            at = {"append": int(found.size()), "prepend": offset}.get(how)
                            if at is None:
                                at = int(t[i + 5][2]) + offset
                                at = at + int(found.size()) + 1 if at < 0 else at
                            found.addTag(at, value.copy())
                else:
                    raise SimError(f"data modify {how}")
            except jpype.JException as error:
                raise Fail(str(error.getMessage())) from None
            self.write_back(entity, tag)
            return 1
        raise SimError(f"data {action}")

    def _item(self, t, i, context):
        action = t[i][1]
        if t[i + 1][1] != "entity":
            raise SimError("item of a block")
        entities = self.select(t[i + 2][2], context)
        done = 0
        for entity in entities:
            slot = entity.slot(t[i + 3][2])
            if action == "modify" and slot not in entity.items and entity.type == "minecraft:item_display" and entity.nbt.contains("item"):
                # an item display a data command gave its item: the item is in its data
                shown = entity.nbt.getCompoundOrEmpty("item")
                parts = shown.getCompoundOrEmpty("components")
                item = {"id": str(shown.getStringOr("id", "")), "components": {str(name): parts.get(name) for name in parts.keySet()}}
                self.apply_modifier(item, t[i + 4][2])
                entity.nbt.put("item", self.item_tag(item))
                self.log.append((self.tick, "item", entity, (slot, t[i + 4][2])))
                done += 1
                continue
            if action == "modify":
                if slot not in entity.items:
                    continue
                self.apply_modifier(entity.items[slot], t[i + 4][2])
                self.log.append((self.tick, "item", entity, (slot, t[i + 4][2])))
            elif action == "replace" and t[i + 4][1] == "with":
                kind, _, components = t[i + 5][2].partition("[")
                item = {"id": id_of(kind), "components": {}}
                for entry in split_top(components[:-1]):
                    name, _, value = entry.partition("=")
                    item["components"][id_of(name.strip())] = snbt(value)
                if item["id"] == "minecraft:air":
                    entity.items.pop(slot, None)
                else:
                    entity.items[slot] = item
                self.log.append((self.tick, "item", entity, (slot, t[i + 5][2])))
            elif action == "replace" and (t[i + 4][1], t[i + 5][1]) == ("from", "entity"):
                sources = self.select(t[i + 6][2], context)
                if len(sources) != 1:
                    raise Fail("item source")
                source = sources[0].items.get(sources[0].slot(t[i + 7][2]))
                if source is None:
                    raise Fail("item replace from an empty slot")
                entity.items[slot] = {"id": source["id"], "components": dict(source["components"])}
                if i + 8 < len(t):
                    self.apply_modifier(entity.items[slot], t[i + 8][2])
                self.log.append((self.tick, "item", entity, (slot, f"copy of {t[i + 7][2]}")))
            else:
                raise SimError(f"item {action}")
            done += 1
        if not done:
            raise Fail("item")
        return done

    def _loot(self, t, i, context):
        """`loot replace entity <display> contents mine <block> <tool>`: the item display takes
        what mining the block gives. With the tool of the pack (silk touch) a block of the tag
        weapons:ground gives itself, as the game's tables say (tools/game/blocks.py); another
        block of the tag weapons:heaves gives the item of the one entry of its loot table (a
        slab, stairs, a carpet give themselves, farmland and a path give dirt); any other block
        gives nothing here."""
        if [t[i + offset][1] for offset in (0, 1, 4)] != ["replace", "entity", "mine"] or t[i + 3][2] != "contents":
            raise SimError("loot: only `replace entity <targets> contents mine <block> <tool>` is modelled")
        if "silk_touch" not in t[i + 6][2]:
            raise SimError(f"loot mine with {t[i + 6][2]}: only a tool with silk touch is modelled")
        entities = self.select(t[i + 2][2], context)
        block = _block_states(self.block(self.position(t[i + 5][2], context)))[0]
        if not entities or block not in self.block_tag("weapons:heaves"):
            raise Fail("loot")
        item = block if block in self.block_tag("weapons:ground") else self.mined(block)
        for entity in entities:
            if entity.type != "minecraft:item_display":
                raise SimError(f"loot into the contents of a {entity.type}")
            entity.nbt.put("item", self.item_tag({"id": item, "components": {}}))
            self.log.append((self.tick, "item", entity, ("contents", item)))
        return len(entities)

    def mined(self, block):
        """The item the loot table of a block gives when it has one pool of one item entry."""
        table = json.loads(_jar.read(f"data/minecraft/loot_table/blocks/{block.removeprefix('minecraft:')}.json"))
        entries = [entry for pool in table["pools"] for entry in pool["entries"]]
        if len(entries) != 1 or id_of(entries[0]["type"]) != "minecraft:item":
            raise SimError(f"loot of {block}: only a table of one item is modelled")
        return id_of(entries[0]["name"])

    def _damage(self, t, i, context):
        targets = self.select(t[i][2], context)
        if len(targets) != 1:
            raise Fail("damage")
        target, amount, by = targets[0], float(t[i + 1][2]), None
        if i + 3 < len(t) and t[i + 3][1] == "by":
            by = self.select(t[i + 4][2], context)[0]
        if i + 2 < len(t) and id_of(t[i + 2][2]) == TAUNT:
            if by is None or amount:
                raise SimError("a taunt is a hit of no damage by an entity")
            target.attacker = by
            if target.type != "minecraft:player":
                target.target = by  # a mob turns on who hit it
            self.log.append((self.tick, "taunt", target, by))
            return 1
        virtual = self.objectives.get("weapons.calc", {}).get("#amount")
        self.log.append((self.tick, "damage", target, (amount, virtual, by)))
        if target.type != "minecraft:player":
            target.health -= amount
            if by is not None:
                target.attacker = by
        return 1

    def _attribute(self, t, i, context):
        entity = self.select(t[i][2], context)[0]
        attribute = id_of(t[i + 1][2])
        if t[i + 2][1] == "get":
            if attribute != "minecraft:max_health":
                raise SimError(f"attribute {attribute}")
            return int(entity.max_health * (float(t[i + 3][2]) if i + 3 < len(t) else 1.0))
        if t[i + 2][1] == "base":
            if t[i + 3][1] != "set":
                raise SimError(f"attribute {attribute} base {t[i + 3][1]}")
            if attribute == "minecraft:max_health":
                entity.max_health = float(t[i + 4][2])
            entity.attributes[attribute] = float(t[i + 4][2])
            return 1
        action, modifier = t[i + 3][1], (attribute, t[i + 4][2])
        if (action == "add") == (modifier in entity.modifiers):
            raise Fail("attribute modifier")
        (entity.modifiers.add if action == "add" else entity.modifiers.remove)(modifier)
        self.log.append((self.tick, "attribute", entity, (action, *modifier)))
        return 1

    def _ride(self, t, i, context):
        riders = self.select(t[i][2], context)
        if len(riders) != 1:
            raise Fail("ride")
        if t[i + 1][1] == "dismount":
            if riders[0].vehicle is None:
                raise Fail("not riding")
            riders[0].vehicle = None
            return 1
        vehicles = self.select(t[i + 2][2], context)
        if len(vehicles) != 1 or riders[0].vehicle is not None or vehicles[0].type == "minecraft:player":
            raise Fail("ride")
        riders[0].vehicle = vehicles[0]
        return 1

    def _summon(self, t, i, context):
        entity = Entity(t[i][2], self.position(t[i + 1][2], context) if i + 1 < len(t) else context.pos)
        if i + 2 < len(t):
            entity.nbt = snbt(t[i + 2][2])
            for name in entity.nbt.getListOrEmpty("Tags"):
                entity.tags.add(str(name.asString().orElse("")))
            entity.nbt.remove("Tags")
        self.entities.append(entity)
        self.log.append((self.tick, "summon", entity, entity.pos))
        return 1

    def _random(self, t, i, context):
        low, _, high = t[i + 1][2].partition("..")
        return self.random.randint(int(low), int(high))

    def _setblock(self, t, i, context):
        where, block = self.position(t[i][2], context), t[i + 1][2]
        if "[" in block or "{" in block or i + 2 < len(t):
            raise SimError(f"setblock {block}: states, data and modes are not modelled")
        if self.block(where) == id_of(block):
            raise Fail("the block is already there")
        place = (math.floor(where[0]), math.floor(where[1]), math.floor(where[2]))
        self.blocks[place] = id_of(block)
        self.log.append((self.tick, "block", None, (place, id_of(block))))
        return 1

    def _fill(self, t, i, context):
        low = self.position(t[i][2], context)
        high = self.position(t[i + 1][2], context)
        block = t[i + 2][2]
        if "[" in block or "{" in block:
            raise SimError(f"fill {block}: states and data are not modelled")
        wanted = None
        if i + 3 < len(t):
            if t[i + 3][1] != "replace" or i + 4 >= len(t):
                raise SimError(f"fill {t[i + 3][1]}: only replace with a filter is modelled")
            wanted = t[i + 4][2]
        spans = [(math.floor(min(low[axis], high[axis])), math.floor(max(low[axis], high[axis]))) for axis in range(3)]
        changed = 0
        for x in range(spans[0][0], spans[0][1] + 1):
            for y in range(spans[1][0], spans[1][1] + 1):
                for z in range(spans[2][0], spans[2][1] + 1):
                    place = (x, y, z)
                    if wanted is not None and not self.block_is(place, wanted):
                        continue
                    if self.block(place) == id_of(block):
                        continue
                    self.blocks[place] = id_of(block)
                    self.log.append((self.tick, "block", None, (place, id_of(block))))
                    changed += 1
        if not changed:
            raise Fail("fill")
        return changed

    def _rotate(self, t, i, context):
        """RotateCommand: the rotation is read in the context of the command; a relative part
        turns the entity by what is missing from its own (the same, for a command run at it)."""
        entities = self.select(t[i][2], context)
        if len(entities) != 1:
            raise Fail("rotate")
        if t[i + 1][1] != "rotation":
            raise SimError("rotate facing")
        yaw, pitch = self.rotation(t[i + 1][2], context)
        entities[0].rot = ((yaw + 180) % 360 - 180, max(-90.0, min(90.0, pitch)))
        self.log.append((self.tick, "rotate", entities[0], entities[0].rot))
        return 1

    def _time(self, t, i, context):
        if t[i][1] == "query" and t[i + 1][2] == "gametime":
            return self.tick
        if t[i][1] == "query" and id_of(t[i + 1][2]) == "minecraft:day":
            return self.daytime % 24000
        raise SimError(f"time {t[i][1]} {t[i + 1][2]}")
