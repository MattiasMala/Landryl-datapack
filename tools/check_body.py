"""The body of a player during an attack (landryl/body.py, docs/combat), checked without opening
the game against the code that will draw it: the game's own player model and the two mods
that animate it (tools/game/emf.py), while the pack plays on the model world
(tools/game/world.py).

    uv run --project <beet monorepo> --with jpype1 python tools/check_body.py     (or check.bat)
    ... tools/check_body.py server follows      only those cases

Run it after a build. It needs Entity Model Features and Entity Texture Features in the mods
folder of the game instance. The cases:
  files     the two model files of the resource pack, read by the mod: the animation of
            landryl/body.py on the root of the game's model, nothing else
  accepted  the mod takes the animation: its parser every line, its compiler the whole
  model     what landryl/body.py takes the game's model to be, against the game's model; what it
            takes the display to do in each animation, against landryl/moves.py
  server    the flags the pack writes on the weapon in the hand, and when: for the attack of
            every weapon, for every move, while Shift charges the ultimate; and on the weapon
            of the Shadow Double, for its stabs and for what it repeats
  reads     the mods' test of the NBT of the player, and of an image of a player, sees those
            flags
  same      the compiled animation, run frame after frame on the game's model, moves every
            part as landryl/body.py says, while the pack plays and through every animation one
            after the other: previews/body_<category>.png, which landryl/body.py draws, show
            what the game will draw
  follows   in every animation the hands are on the weapon the display shows, each on its
            place; the sword never changes hands; a spin turns the whole body; the distances
            are printed
Only the game can tell: that the mods find the files, how the body looks, whether its clock
keeps time with the display (landryl/body.py LEAD, AIM_LAG), and that the mods turn the whole
model when the animation turns the part `root` (they give an animation the model under that
name: EMFModelHandler.setupAnimationsFromJemToModel).
"""
import itertools
import math
import random
import re
import sys
from pathlib import Path
from typing import NamedTuple

sys.path.insert(0, str(Path(__file__).resolve().parent))
from game import emf, jvm  # noqa: E402

emf.start()  # before the model world: the JVM has to start with the mods on it
from com.mojang.blaze3d.vertex import PoseStack  # noqa: E402
from game.player import Game, give  # noqa: E402
from game.report import check, run  # noqa: E402
from net.minecraft.client.model import HumanoidModel  # noqa: E402
from net.minecraft.client.model.geom.builders import CubeDeformation  # noqa: E402
from net.minecraft.client.model.player import PlayerModel  # noqa: E402
from net.minecraft.client.renderer.entity.state import AvatarRenderState  # noqa: E402
from net.minecraft.core.component import DataComponentPatch, DataComponents  # noqa: E402
from net.minecraft.nbt import CompoundTag, NbtOps  # noqa: E402
from net.minecraft.world.entity import EquipmentSlot  # noqa: E402
from org.joml import Vector3f  # noqa: E402

from landryl.body import (  # noqa: E402
    AIM_LAG, ARMS, AWAY, BODY_ANIMATIONS, CHANNELS, FILES, FLAG_NUMBER, FLAG_RESTART, HAND, HELD, NO_BODY, NUMBER_BITS, PARTS, QUATERNION, SAG, STRETCH, VARIABLE, WRAP,
    Body, body_category, body_flags, body_number, channel_value, channels, hand, held_at, holds, lets_go, program, single, standing, takes_hold, text,
)
from landryl.abilities import SUPER_FULL, ULTIMATES  # noqa: E402
from landryl.combat import cooldown_ticks  # noqa: E402
from landryl.moves import ANIMATIONS, LINGER_TICKS, MOVES  # noqa: E402

MODEL_DATA = "minecraft:custom_model_data"
SAVED = jvm.registries().createSerializationContext(NbtOps.INSTANCE)  # how the game writes a value as NBT
PART_FIELDS = {"head": "head", "body": "body", "right_arm": "rightArm", "left_arm": "leftArm", "right_leg": "rightLeg", "left_leg": "leftLeg"}
VALUE_FIELDS = {"tx": "x", "ty": "y", "tz": "z", "rx": "xRot", "ry": "yRot", "rz": "zRot", "sy": "yScale"}
# the values of the game's model the animation is given and may change: where each part is and how it is turned, and how long an arm is
VALUES = [(part, name) for part in PARTS for name in VALUE_FIELDS if name != "sy" or part.endswith("_arm")]
LINES = [(key, text(expression)) for key, expression in program()]
ANIMATION = emf.Compiled(LINES)
PLAYED = {move.name: move.animation or move.name for move in MOVES}  # move → its animation
NUMBERS = {name: place + 1 for place, name in enumerate(BODY_ANIMATIONS)}  # animation → its number
CATEGORIES = sorted({body_category(name) for name in BODY_ANIMATIONS})
WEAPON = {"acies": "test_acies", "gladius": "test_gladius", "gravis": "test_gravis", "hasta": "test_hasta", "telum": "test_telum", "focus": "false_orb_of_dominance"}  # a weapon of each category
# Some poses of the display are out of the reach of an arm, over the head (a blow from above)
# or at the far end of a lunge: the hand reaches for its hold, and is short of it. The worst
# that may be, pixels of the model, for a player who stands and looks level: of the first hand,
# and of the second one (the hand on the string of a bow, far out to the right, most of all).
SHORT = (4.0, 6.0)
# Otherwise a hand is on its hold to this many pixels: an arm that points nearly straight up
# has no side to turn to, one whose hold is nearer than it can fold goes past it.
NEAR = 2.0


def cooldown(game) -> int:
    return cooldown_ticks()[game.score("weapons.speed_tier")]


# ------------------------------------------------------------------ the weapon in the hand
def held(game):
    return game.player.items.get(game.player.slot("weapon.mainhand"))


def flags_of(item) -> list[bool]:
    """The flags of minecraft:custom_model_data of an item of the model world, read by the
    game's codec; none when the item has no such component."""
    present = None if item is None else item["components"].get(MODEL_DATA)
    if present is None:
        return []
    return [bool(flag) for flag in DataComponents.CUSTOM_MODEL_DATA.codecOrThrow().parse(SAVED, present).getOrThrow().flags()]


def _stack(item) -> CompoundTag:
    """An item as the game saves a stack. Of its components only minecraft:custom_model_data,
    saved by the game's codec."""
    components = DataComponentPatch.builder()
    present = item["components"].get(MODEL_DATA)
    if present is not None:
        components.set(DataComponents.CUSTOM_MODEL_DATA, DataComponents.CUSTOM_MODEL_DATA.codecOrThrow().parse(SAVED, present).getOrThrow())
    stack = CompoundTag()
    stack.putString("id", item["id"])
    stack.putInt("count", 1)
    stack.put("components", DataComponentPatch.CODEC.encodeStart(SAVED, components.build()).getOrThrow())
    return stack


def player_tag(item):
    """The NBT of a player who holds the item, as the mods get it from the game
    (NbtPredicate.getEntityTagToCompare: SelectedItem is the stack as the game saves one)."""
    tag = CompoundTag()
    tag.putFloat("Health", 20.0)
    if item is not None:
        tag.put("SelectedItem", _stack(item))
    return tag


def image_tag(item):
    """The NBT of an image of a player (a mannequin) that holds the item: a living entity
    saves what it holds and wears under `equipment`, by the name of the slot."""
    tag = CompoundTag()
    tag.putFloat("Health", 20.0)
    if item is not None:
        worn = CompoundTag()
        worn.put(str(EquipmentSlot.MAINHAND.getSerializedName()), _stack(item))
        tag.put("equipment", worn)
    return tag


def weapon(world, number: int, turn: int) -> dict:
    """A weapon with the flags the pack writes at the start of an animation: its item
    modifier on an item (an image of a player gets the same ones)."""
    item = {"id": "minecraft:carrot_on_a_stick", "components": {}}
    world.apply_modifier(item, f"weapons:move/body/{number}_{turn}")
    return item


# ------------------------------------------------------------------ the game's model
class Model:
    """The player model of the game, posed by the game for a player who holds an item in the
    right hand (HumanoidModel.setupAnim)."""

    def __init__(self, slim: bool = False):
        self.model = PlayerModel(PlayerModel.createMesh(CubeDeformation.NONE, slim).getRoot().bake(64, 64), slim)
        self.state = AvatarRenderState()
        self.state.rightArmPose = HumanoidModel.ArmPose.ITEM

    def part(self, name: str):
        return self.model.root() if name == "root" else getattr(self.model, PART_FIELDS[name])

    def pose(self, pitch: float = 0.0, yaw: float = 0.0, crouching: bool = False, age: float = 0.0, walking: bool = False) -> dict[str, float]:
        """The values of the parts for a player `age` ticks old who looks `pitch` degrees
        down, `yaw` to the right of the body."""
        state = self.state
        state.xRot, state.yRot, state.isCrouching, state.ageInTicks = pitch, yaw, crouching, age
        state.walkAnimationPos, state.walkAnimationSpeed = (age, 1.0) if walking else (0.0, 0.0)
        self.model.setupAnim(state)
        return {f"{part}.{name}": float(getattr(self.part(part), VALUE_FIELDS[name])) for part, name in VALUES}

    def put(self, values: dict[str, float]):
        for key, number in values.items():
            part, name = key.split(".")
            setattr(self.part(part), VALUE_FIELDS[name], number)

    def hand(self, arm: str) -> tuple[float, float, float]:
        """Where the hand of an arm is in model space, by the game's own transforms: of the
        model as a whole, then of the part (HumanoidModel.translateToHand)."""
        stack = PoseStack()
        self.model.root().translateAndRotate(stack)
        self.part(f"{arm}_arm").translateAndRotate(stack)
        point = stack.last().pose().transformPosition(Vector3f(0.0, HAND / 16, 0.0))
        return (float(point.x()) * 16, float(point.y()) * 16, float(point.z()) * 16)


# ------------------------------------------------------------------ a client that draws the player
class Seen(NamedTuple):
    """One frame of a client: the tick of the game and how far into it, the move in progress
    and the ticks since it started, the flags of the weapon, the parts as the game posed them
    and as the animation left them, where the two hands are, how much each hand holds (1: it
    is on the weapon, 0: it has let go, or holds nothing), and whether the frame was the
    first-person hand."""

    tick: int
    part: float
    move: str | None
    since: float
    flags: list[bool]
    game: dict[str, float]
    moved: dict[str, float]
    hands: dict[str, tuple[float, float, float]]
    holding: dict[str, float]
    first_person: bool


class Client:
    """A player as a client draws them, frame after frame: the game's model, the animation
    the mod compiled with the variables the mod keeps for the player, and landryl/body.py run
    beside it on the same values."""

    def __init__(self):
        self.model, self.body = Model(), Body()
        self.kept: dict[str, float] = {}  # the variables of the mod
        self.off: list[tuple[float, str, float, float]] = []  # (time, name, the mod's value, landryl/body.py's) where the two differ
        self.apart = 0.0  # the most they ever differ
        self.frames = 0

    def frame(self, time: float, flags: list[bool], pitch: float = 0.0, yaw: float = 0.0, crouching: bool = False, walking: bool = False,
              image: bool = False, **truths: bool):
        """Draws the player once, at a time of the game (ticks). The mod tests the NBT given
        to emf.drawn(); landryl/body.py is told `flags` (image: they are those of an image of a
        player). Returns the parts as the game posed them and as the animation left them."""
        clock = single(time % WRAP)
        game = self.model.pose(pitch, yaw, crouching, clock, walking)
        given = {"time": clock, "head_pitch": pitch, "head_yaw": yaw, **game, **{name: False for name in ANIMATION.truths}, **truths}
        given.update({name: self.kept.get(name, 0.0) for name in ANIMATION.numbers if name.startswith(VARIABLE)})
        written = ANIMATION.frame(given)
        self.kept.update({name: number for name, number in written.items() if name.startswith(VARIABLE)})
        moved = {name: number for name, number in written.items() if not name.startswith(VARIABLE)}
        self.model.put(moved)
        said = self.body.frame(clock, flags, pitch, yaw, crouching, parts=game, image=image, **truths)
        for name, number in written.items():
            wanted = self.body.kept[name] if name.startswith(VARIABLE) else said[name]
            self.apart = max(self.apart, abs(number - wanted))
            if not abs(number - wanted) <= 1e-4 + 1e-5 * abs(wanted):
                self.off.append((round(time, 3), name, number, wanted))
        self.frames += 1
        return game, {**game, **moved}

    def holding(self) -> dict[str, float]:
        return {"right": self.kept.get(f"{VARIABLE}kr", 0.0), "left": self.kept.get(f"{VARIABLE}kl", 0.0)}


def watch(game, client, ticks: int, hold: int, wait: int = 0, start: float = 1000.0, seed: int = 1, hand_every: int = 0,
          pitch: float = 0.0, yaw: float = 0.0, crouching: bool = False, walking: bool = False) -> list[Seen]:
    """Plays `ticks` game ticks, the attack button held from tick `wait` + 1 for `hold` ticks,
    while the client draws the player about three times a tick at uneven moments, as a screen
    does (every `hand_every`-th time as the first-person hand). The mods read the NBT of a
    player once a game tick, on its first frame (ETF MixinEntity etf$getNbtThisTick)."""
    moments = random.Random(seed)
    seen = []
    for number in range(1, ticks + 1):
        game.tick(hold=wait < number <= wait + hold)
        item = held(game)
        emf.drawn(player_tag(item))
        flags = flags_of(item)
        started = [(tick, name) for tick, name in game.moves() if tick <= game.world.tick]
        move, since = (started[-1][1], game.world.tick - started[-1][0]) if started else (None, 0)
        part = moments.uniform(0.02, 0.3)
        while part < 1:
            first_person = bool(hand_every) and (client.frames + 1) % hand_every == 0
            posed, moved = client.frame(start + number + part, flags, pitch, yaw, crouching, walking, **({"is_first_person_hand": True} if first_person else {}))
            seen.append(Seen(number, part, move, since + part, flags, posed, moved, {arm: client.model.hand(arm) for arm in ARMS}, client.holding(), first_person))
            part += moments.uniform(0.22, 0.45)
    emf.drawn(None)
    return seen


def shown(world, client, name: str, start: float, turn: int = 1, more: int = 2, seed: int = 1, image: bool = False,
          pitch: float = 0.0, yaw: float = 0.0, crouching: bool = False) -> list[Seen]:
    """The client draws the player through an animation, with no game: from the tick `start`
    the weapon in the hand has the flags of the animation, to its last pose and `more` ticks
    on (image: the model is the one of an image of a player, the flags read in its NBT)."""
    moments = random.Random(seed)
    item = weapon(world, NUMBERS[name], turn)
    flags = flags_of(item)
    seen = []
    for tick in range(ANIMATIONS[name].end + more + 1):
        emf.drawn(image_tag(item) if image else player_tag(item))
        part = 0.0 if tick == 0 else moments.uniform(0.02, 0.3)
        while part < 1:
            posed, moved = client.frame(start + tick + part, flags, pitch, yaw, crouching, image=image)
            seen.append(Seen(tick, part, name, tick + part, flags, posed, moved, {arm: client.model.hand(arm) for arm in ARMS}, client.holding(), False))
            part += moments.uniform(0.22, 0.45)
    emf.drawn(None)
    return seen


def rest(client, start: float, ticks: int = 2, **how):
    """The client draws the player who holds a weapon that is shown, for a few ticks."""
    emf.drawn(player_tag(None))
    for step in range(ticks * 3):
        client.frame(start + step / 3, [], **how)


def untouched(frames: list[Seen]) -> list[tuple[int, str]]:
    """(tick, value) of the frames in which the animation changed a part the game posed."""
    return [(frame.tick, key) for frame in frames for key, number in frame.moved.items() if abs(number - frame.game[key]) > 1e-6][:3]


class Gaps(NamedTuple):
    """In the frames of an animation from its second tick on (in the first the body gets into
    it), pixels of the model: the worst the first hand is from its hold; the worst the other
    hand is from its own while it holds; the worst either is from its hold while its arm is
    not yet as long as it gets (it is not reaching for a hold out of its reach); and the
    share of the frames in which the other hand holds."""

    first: float
    second: float
    idle: float
    share: float


def gaps(frames: list[Seen], name: str, **view) -> Gaps:
    grasp = BODY_ANIMATIONS[name]
    first, other = ("right", "left") if grasp.right is not None else ("left", "right")
    worst, second, idle, holding, counted = 0.0, 0.0, 0.0, 0, 0
    for frame in frames:
        if frame.since < 1 or frame.since > ANIMATIONS[name].end:
            continue
        wanted = holds(name, frame.since, view.get("pitch", 0.0), view.get("yaw", 0.0), view.get("crouching", False))
        counted += 1
        for arm in (first, other):
            if wanted[arm] is None or frame.holding[arm] <= 0.99:
                continue
            gap = math.dist(frame.hands[arm], wanted[arm])
            if frame.moved[f"{arm}_arm.sy"] < 1 + STRETCH - 1e-3:
                idle = max(idle, gap)
            if arm == first:
                worst = max(worst, gap)
            else:
                second, holding = max(second, gap), holding + 1
    return Gaps(worst, second, idle, holding / max(counted, 1))


# ------------------------------------------------------------------ the cases
def files():
    names = sorted({part for line in LINES for part in re.findall(r"(?<![\w.])([a-z_]+)\.(?:[tr][xyz]|sy)(?!\w)", " ".join(line))})
    check("the animation moves the head, the torso and the arms, and turns the model as a whole", names, ["body", "head", "left_arm", "right_arm", "root"])
    known = emf.player_parts()
    check("the mod knows each of those parts on the player model (root is the model itself)", [name for name in names if name != "root" and name not in known], [])
    root = Model().model.root()
    check("and the game's model has them", [name for name in names if name != "root" and not root.hasChild(known.get(name, name))], [])
    for name in FILES:
        described = emf.read_model(jvm.RESOURCE_PACK / f"assets/minecraft/emf/cem/{name}.jem")
        check(f"{name}.jem: one entry, on the root of the game's model, that adds to it and has no shape of its own",
              [(str(part.part), bool(part.attach), len(part.boxes), int(part.submodels.size()), str(part.model)) for part in described.models], [("root", True, 0, 0, "")])
        read = emf.lines(described.models[0])
        check(f"{name}.jem: its animation, as the mod rewrites it, is the one of landryl/body.py line by line (the build wrote this version)",
              next(((place, got, wanted) for place, (got, wanted) in enumerate(itertools.zip_longest(read, LINES)) if got != wanted), None), None)


def accepted():
    check("the mod's parser takes every line of the animation (one refused, and the game drops them all)", ANIMATION.refused, [])
    check("the mod compiles the animation, in one piece", ANIMATION.pieces, 1)
    if ANIMATION.pieces != 1:
        return
    asked = sorted(name for name in ANIMATION.reads if not name.startswith(VARIABLE) and name.split(".")[0] not in PARTS)
    check("what the animation asks the game, but for the parts: the clock, where the head looks, and where the model is drawn", asked, sorted(["time", "head_pitch", "head_yaw", *AWAY]))
    check("every line is a number: a variable or a value of a part", sorted(name for name in ANIMATION.writes if name in ANIMATION.truths), [])
    longest = max(len(expression) for _, expression in LINES)
    print(f"     the animation: {len(LINES)} lines, {sum(len(expression) for _, expression in LINES)} characters, the longest line {longest}")


def model():
    game_model = Model()
    wrong = []
    for pitch, yaw, crouching in itertools.product((0.0, 40.0, -25.0), (0.0, 30.0), (False, True)):
        posed, mine = game_model.pose(pitch, yaw, crouching), standing(pitch, yaw, crouching)
        for key, number in posed.items():
            part, name = key.split(".")
            # the game's arms sway (AnimationUtils.bobArms), its legs are a hair askew
            sway = {"rz": 0.1001, "rx": 0.0501}.get(name, 0.0) if part.endswith("_arm") else 0.0051 if part.endswith("_leg") and name in ("ry", "rz") else 0.0
            if abs(number - mine[key]) > sway + 1e-4:
                wrong.append((pitch, yaw, crouching, key, round(number, 4), round(mine[key], 4)))
    check("a player standing or crouching: landryl/body.py's values of the parts are the game's, but for the sway of the arms; the model as a whole is not turned, an arm is its own length",
          wrong[:4], [])

    turns = random.Random(7)
    wrong = []
    for _ in range(40):
        pose = {f"{part}.{name}": turns.uniform(1.0, 1.0 + STRETCH) if name == "sy" else turns.uniform(-6, 6) if name[0] == "t" else turns.uniform(-3.1, 3.1) for part, name in VALUES}
        pose.update({f"root.t{axis}": 0.0 for axis in "xyz"})
        game_model.put(pose)
        for arm in ARMS:
            if math.dist(game_model.hand(arm), hand(pose, arm)) > 1e-3:
                wrong.append((arm, game_model.hand(arm), hand(pose, arm)))
    check("the hand of an arm turned any way and grown, the model turned any way as a whole: where landryl/body.py puts it is where the game's parts have it", wrong[:2], [])

    wrong, off, weights = [], [], []
    pieces = 0
    for name, grasp in BODY_ANIMATIONS.items():
        animation, found = ANIMATIONS[name], channels(name)
        pieces = max(pieces, *(len(found[channel][1]) for channel in QUATERNION))
        for step in range(8 * (animation.end + 3) + 1):
            tick = step / 8
            state = animation.state(tick)
            now = {channel: channel_value(found[channel], tick) for channel in CHANNELS}
            exact = (*state.hand, *animation.aim(min(max(tick - AIM_LAG, 0.0), animation.end)))
            for channel, wanted in (*zip(CHANNELS[:5], exact), ("sc", state.scale)):
                if abs(now[channel] - wanted) > 1e-9:
                    wrong.append((name, tick, channel, now[channel], wanted))
            # where the hands hold, from the turn of the weapon as the animation works it out: the quaternion made a unit one, the weapon's length and its leading side turned by it
            x, y, z, w = (now[channel] / math.sqrt(sum(now[other] ** 2 for other in QUATERNION)) for channel in QUATERNION)
            along = (2 * (x * y - z * w), 1 - 2 * (x * x + z * z), 2 * (y * z + x * w))
            ahead = (2 * (x * z + y * w), 2 * (y * z - x * w), 1 - 2 * (x * x + y * y))
            worked = {"right": tuple(part * now["ro"] * now["sc"] for part in along),
                      "left": tuple((far * now["lo"] - front * now["lb"]) * now["sc"] for far, front in zip(along, ahead))}
            for arm, wanted in held_at(name, tick).items():
                if wanted is not None and math.dist(worked[arm], wanted) > 2 * SAG:
                    off.append((name, tick, arm, worked[arm], wanted))
            # how much each hand holds: the first one all along; the second one takes hold while a weapon is raised from rest, and lets go while it is taken back there
            taken, left = takes_hold(name), lets_go(name)
            second = 0.0 if grasp.left is None and grasp.string is None or grasp.right is None else 1.0
            if taken:
                second *= min(max((tick - taken[0]) / taken[1], 0.0), 1.0)
            if left:
                second *= 1.0 - min(max((tick - left[0]) / left[1], 0.0), 1.0)
            first = "r" if grasp.right is not None else "l"
            if abs(now[f"{first}h"] - 1.0) > 1e-9 or (first == "r" and abs(now["lh"] - second) > 1e-9) or (first == "l" and now["rh"] != 0.0):
                weights.append((name, tick, now["rh"], now["lh"], second))
    check(f"the grip, the size and the aim of the display at each eighth of a tick of every animation: the ramps the animation is made of give those of landryl/moves.py, the aim {AIM_LAG} tick late", wrong[:3], [])
    check(f"and so they give where each hand holds the weapon, to {2 * SAG:g} blocks: the weapon turns by the shortest way, cut into straight pieces", off[:3], [])
    check("the first hand holds all along; the second one takes hold while a weapon is raised from where it was left, and lets go while it is taken back there", weights[:3], [])
    back = sorted(name for name in BODY_ANIMATIONS if lets_go(name))
    check("every sweep, swing and thrust of a weapon held in both hands ends with the weapon in one hand; a bow stays in both, and so does a weapon that is held up or out",
          ([name for name in ("gladius_sweep", "gladius_sweep_left", "gravis_swing", "hasta_thrust", "focus_bolt", "gladius_spin") if name not in back],
           [name for name in back if body_category(name) in ("acies", "telum") or name.rpartition("_")[2] in ("guard", "brace", "charge", "ultimate", "pour", "dive")]), ([], []))
    print(f"     the turn of the weapon in an animation: {pieces} pieces at most")


def server():
    for category in CATEGORIES:
        game = Game(WEAPON[category])
        game.tick(hold=True)
        started = game.moves()
        name = started[-1][1] if started else None
        check(f"{category}: the attack starts a move that moves the body; the weapon in the hand is hidden and says which animation",
              (bool(name) and PLAYED[name] in BODY_ANIMATIONS, flags_of(held(game))), (True, body_flags(NUMBERS.get(PLAYED.get(name), 0), 1)))
    wrong = [move.name for move in MOVES if body_number(move) != NUMBERS.get(PLAYED[move.name], 0) or (body_number(move) == 0) != (PLAYED[move.name] in NO_BODY)]
    check("every move plays the animation of the body of its own animation; none only when the weapon has left the hand", wrong, [])
    game = Game("test_gladius")
    wrong = []
    for move in MOVES:
        game.player.items[game.player.slot("weapon.mainhand")]["components"].pop(MODEL_DATA, None)
        game.world.run(f"weapons:move/start/{move.name}", game.context())
        said = flags_of(held(game))
        if said != [True] if body_number(move) == 0 else said[FLAG_NUMBER:] != body_flags(body_number(move), 0)[FLAG_NUMBER:]:
            wrong.append((move.name, said))
    check("every move, started: the weapon in the hand says the number of its animation (none: it is only hidden)", wrong[:3], [])

    game = Game("test_gladius")
    cd = cooldown(game)
    seen = []
    for _ in range(2 * cd + 30):
        game.tick(hold=game.world.tick < 2 * cd + 1)
        seen.append((flags_of(held(game)), len(game.displays())))
    starts = game.moves()
    check("gladius: three sweeps, from the right, the left, the right", [name for _, name in starts], ["gladius_sweep", "gladius_sweep_left", "gladius_sweep"])
    said = [body_flags(NUMBERS["gladius_sweep"], 1), body_flags(NUMBERS["gladius_sweep_left"], 0), body_flags(NUMBERS["gladius_sweep"], 1)]
    check("at the start of a sweep the weapon in the hand is hidden, says which animation, and flag 1 turns over", [seen[tick - 1][0] for tick, _ in starts], said)
    wanted = []
    for number in range(1, len(seen) + 1):
        last = [flags for (tick, _), flags in zip(starts, said) if tick <= number]
        wanted.append(last[-1] if last and seen[number - 1][1] else [])
    check("it says so for as long as the display of the sweep is there; then it has no flags, and is shown", [flags for flags, _ in seen], wanted)
    check("in the end the weapon is shown, the display gone", seen[-1], ([], 0))

    game = Game("test_gladius", nodes=["wide_arc"])
    game.tick(hold=True, count=cd + 1)
    check("wide arc: the animations of the wide sweeps", ([name for _, name in game.moves()], flags_of(held(game))),
          (["gladius_wide", "gladius_wide_left"], body_flags(NUMBERS["gladius_wide_left"], 0)))

    game = Game("test_gladius", nodes=["wind_slash"])
    game.world.set_score(game.player, "weapons.hp", game.score("weapons.max_hp"))
    game.cast("wind_slash")
    game.tick()
    check("an ability moves the body with the animation it plays (Wind Slash: the sweep)", (game.moves()[-1][1], flags_of(held(game))), ("gladius_wind", body_flags(NUMBERS["gladius_sweep"], 1)))

    game = Game("test_hasta")
    game.tick(hold=True)
    game.world.run("weapons:move/start/hasta_flight", game.context())
    check("a move that does not move the body (a thrown spear in flight) leaves only the flag that hides the weapon: the number of the attack before is gone",
          flags_of(held(game)), [True])

    game = Game("test_gladius")
    game.tick(hold=True, count=3)
    give(game.player, "test_acies", 2, slot="hotbar.1")
    game.player.selected = 1
    game.check()
    check("changing weapon during a sweep: the old one is shown again, no flag left on it", flags_of(game.player.items["hotbar.0"]), [])

    # the charge of the ultimate (weapons:ability/charge/*): Shift held raises the weapon, Shift let go lowers it
    for category in CATEGORIES:
        key = ULTIMATES[category][0]
        game = Game(WEAPON[category], nodes=[key], ultimate=1)
        game.world.set_score(game.player, "weapons.super", SUPER_FULL)
        game.tick()
        said = []
        for sneaking, ticks in ((True, 8), (False, 1), (False, LINGER_TICKS + 1)):
            game.player.sneaking = sneaking
            for _ in range(ticks):
                game.world.run("weapons:ability/key", game.context())
                game.tick()
            said.append(flags_of(held(game)))
        check(f"{category}: while Shift charges the ultimate the body holds the weapon raised; Shift let go, the weapon is only hidden while its display lowers it, then shown",
              said, [body_flags(NUMBERS[f"{category}_ultimate"], 1), [True], []])

    # --- an image of a player: the Shadow Double (weapons:ability/acies/shadow_double/*).
    # During a move it gets what a player gets: a weapon display of its own at its eyes, the
    # weapon hidden in its hand meanwhile with a player's flags (weapons:moves image_plays)
    def doubled(*nodes):
        """A game whose player has just left their double where they stand, and the double."""
        game = Game("test_acies", nodes=["shadow_double", *nodes])
        game.world.set_score(game.player, "weapons.hp", game.score("weapons.max_hp"))
        game.cast("shadow_double")
        game.tick(count=3)
        return game, [entity for entity in game.world.entities if "weapons.double" in entity.tags][0]

    def in_hand(image):
        return flags_of(image.items.get(image.slot("weapon.mainhand")))

    def display_of(game, image):
        found = [e for e in game.world.entities if e.type == "minecraft:item_display" and "weapons.image.display" in e.tags
                 and game.world.score(e, "weapons.image") == game.world.score(image, "weapons.t.a")]
        return found[0] if found else None

    game, double = doubled()
    check("the double holds the weapon of its owner, shown, and says nothing: its body is the game's, and it has no display",
          (in_hand(double), display_of(game, double)), ([], None))
    enemy = game.mob(0, 2)
    game.tick()
    shown_item = display_of(game, double).items.get("contents")
    held_item = double.items.get(double.slot("weapon.mainhand"))
    check("the display of the double holds a copy of the weapon in its hand",
          (shown_item["id"], str(shown_item["components"].get("minecraft:item_model"))),
          (held_item["id"], str(held_item["components"].get("minecraft:item_model"))))
    said = [(in_hand(double), display_of(game, double) is not None)]
    game.world.entities.remove(enemy)
    lasts = ANIMATIONS["acies_stab"].end + LINGER_TICKS
    for _ in range(lasts + 1):
        game.tick()
        said.append((in_hand(double), display_of(game, double) is not None))
    check("the double stabs an enemy in its reach: a display of its own plays the stab while the weapon in its hand, hidden, says its animation with a player's flags, for its length "
          "and as long after it as a player's display stays; then the display goes and the weapon is shown",
          said, [(body_flags(NUMBERS["acies_stab"], 1), True)] * lasts + [([], False)] * 2)
    for key in ("puncture", "whirling_blades", "eviscerate", "riposte", "fan_of_knives", "umbral_blades", "death_sentence", "nightfall"):
        game, double = doubled(key)
        if key != "riposte":  # its stance would answer an enemy that near at once
            game.mob(0, 3)
        game.cast(key, test=True)
        game.tick()  # a cast starts on the next tick
        cast = PLAYED[game.moves()[-1][1]]
        said = in_hand(double)
        check(f"the double repeats {key}: its body goes through the animation its owner's does ({cast}), its weapon hidden in its hand, its display out",
              (said[:FLAG_RESTART], said[FLAG_NUMBER:], display_of(game, double) is not None),
              ([True], body_flags(NUMBERS[cast], 0)[FLAG_NUMBER:], True))
    # the body is posed from the pitch of the head (the animation reads head_pitch): the
    # double repeating next to an enemy must hold a player's look, which goes from the eyes
    # to the enemy's, or its whole body and its display aim wrong
    game, double = doubled("puncture")
    prey = game.mob(0, 2)
    game.world.set_score(double, "weapons.a.image_wait", 999)  # its own stab would turn it to the enemy's feet
    game.cast("puncture", test=True)
    game.tick()
    wanted = -math.degrees(math.atan2((prey.pos[1] + prey.eye) - (double.pos[1] + double.eye),
                                      math.hypot(prey.pos[0] - double.pos[0], prey.pos[2] - double.pos[2])))
    check("the double repeats next to an enemy: its head holds a player's look, from its eyes to the enemy's (the pitch its body follows)",
          round(double.rot[1] - wanted, 2), 0.0)

    game, double = doubled("riposte")
    game.cast("riposte", test=True)
    game.tick(count=ANIMATIONS["acies_parry"].end + LINGER_TICKS + 3)
    check("riposte: the double stays in the stance while the stance stands, longer than the animation is, its display out",
          (in_hand(double), display_of(game, double) is not None), (body_flags(NUMBERS["acies_parry"], 1), True))
    game.mob(0, 2)
    game.tick()
    check("riposte: an enemy comes near, and the double answers as its owner does (the animation of the move acies_riposte)",
          in_hand(double), body_flags(NUMBERS[PLAYED["acies_riposte"]], 0))
    game, double = doubled()
    enemy = game.mob(0, 2)
    game.tick()  # the double stabs: its display is out
    game.world.entities.remove(enemy)
    game.cast("shadow_double")
    game.tick(count=2)  # the new double is left on the second tick of the cast's move
    check("cast again in mid-animation: the old double goes, and its display goes with it on that very tick",
          (double.removed, display_of(game, double)), (True, None))


def reads():
    places = FLAG_NUMBER + NUMBER_BITS + 1  # one more than the flags there are

    def told(tag, where: int = 0) -> list[bool]:
        emf.drawn(tag)
        return [emf.nbt_test(f"{HELD[where]}.{place}", "1") for place in range(places)]

    game = Game("test_gladius")
    check("a weapon shown in the hand: the mods see no flag", told(player_tag(held(game))), [False] * places)
    game.tick(hold=True)
    check("during a sweep the mods see the flags the pack wrote, and none after them", told(player_tag(held(game))), [*body_flags(NUMBERS["gladius_sweep"], 1), False])
    wrong = []
    for number, turn in itertools.product(range(1, len(BODY_ANIMATIONS) + 1), range(2)):
        item = weapon(game.world, number, turn)
        if told(player_tag(item)) != [*body_flags(number, turn), False] or any(told(player_tag(item), 1)):
            wrong.append((number, turn, told(player_tag(item))))
    check("every animation, flag 1 either way: the mods see what the item modifier weapons:move/body/<animation>_<flag> wrote, in the hand of a player", wrong[:3], [])
    item = {"id": "minecraft:carrot_on_a_stick", "components": {}}
    game.world.apply_modifier(item, "weapons:move/hide")
    check("a weapon that is only hidden: the first flag alone", told(player_tag(item)), [True, *[False] * (places - 1)])
    check("a player who holds nothing: no flag", told(player_tag(None)), [False] * places)
    emf.drawn(None)


SWUNG = 4  # the tick until which a sweep is on its way across: the display then takes the sword back to the side, and the left hand lets go

VIEWS = {
    "standing, looking level": {},
    "looking 30 degrees down, the head turned 20 to the left": {"pitch": 30.0, "yaw": -20.0},
    "crouching, looking 15 degrees up": {"pitch": -15.0, "crouching": True},
    "walking, the head turned 35 degrees to the right": {"yaw": 35.0, "walking": True},
}


def same():
    if ANIMATION.pieces != 1:
        check("the animation runs", "the mod did not compile it", "compiled")
        return
    cd = cooldown(Game("test_gladius"))
    apart = []

    def agree(label, game, **how):
        client = Client()
        seen = watch(game, client, ticks=6 + 3 * cd + 26, hold=2 * cd + 1, wait=6, **how)
        check(f"{label}: the mod's animation and landryl/body.py give every variable and every part the same value in each of the {client.frames} frames", client.off[:3], [])
        apart.append(client.apart)
        return seen

    for label, how in VIEWS.items():
        seen = agree(label, Game("test_gladius"), **how)
        check(f"{label}: until the first attack, and once the weapon is shown again, the model is the game's, untouched",
              untouched([frame for frame in seen if frame.tick <= 6 or frame.tick > len({frame.tick for frame in seen}) - 4]), [])
    for category in CATEGORIES:
        if category != "gladius":
            agree(f"the attacks of a weapon of the category {category}", Game(WEAPON[category]), seed=6)
    seen = agree("the wide sweeps", Game("test_gladius", nodes=["wide_arc"]), seed=2)
    check("the wide sweeps play their own animations", sorted({frame.move for frame in seen if frame.move}), ["gladius_wide", "gladius_wide_left"])
    agree("across the moment the clock of the mod starts again", Game("test_gladius"), start=float(WRAP - cd - 9), seed=4)
    seen = agree("with every third frame the first-person hand", Game("test_gladius"), hand_every=3, seed=5)
    check("the first-person hand is the game's, untouched, also in the middle of a sweep",
          (untouched([frame for frame in seen if frame.first_person]), any(frame.first_person and frame.flags for frame in seen)), ([], True))
    moved = [frame for frame in seen if not frame.first_person and len(frame.flags) > FLAG_NUMBER and frame.since >= 1]
    check("while the rest of the body moves all the same", (bool(moved), [frame.tick for frame in moved if not untouched([frame])][:3]), (True, []))

    # every animation, one after the other with no rest between two: each starts from where the one before left the weapon
    world = Game("test_gladius").world
    views = random.Random(11)
    client = Client()
    rest(client, 2000.0)
    start, turn = 2003.0, 0
    for name in BODY_ANIMATIONS:
        turn = 1 - turn
        frames = shown(world, client, name, start, turn, seed=views.randrange(1000), pitch=views.uniform(-40, 50), yaw=views.uniform(-30, 30), crouching=views.random() < 0.25)
        start += frames[-1].tick + 1
    check(f"every animation after the one before, for a player who looks anywhere: the mod's animation and landryl/body.py give the same values in each of the {client.frames} frames", client.off[:3], [])
    apart.append(client.apart)
    # an image of a player: the same model, its weapon elsewhere in its NBT and not hidden
    client = Client()
    rest(client, 3000.0)
    frames = shown(world, client, "acies_stab", 3003.0, image=True)
    check("an image of a player whose weapon has a player's flags of an animation (the one that hides it too): the mods see them in its NBT, and its body plays the animation",
          (client.off[:3], max(frame.holding["right"] for frame in frames) > 0.99, flags_of(weapon(world, NUMBERS["acies_stab"], 1))),
          ([], True, body_flags(NUMBERS["acies_stab"], 1)))
    # an image that looks somewhere is posed as a player who looks there: the animation
    # reads head_pitch, the pitch of the entity, the same for both. So the pitch of the
    # Shadow Double decides where its whole body reaches: pitched up, it reaches elsewhere
    client = Client()
    rest(client, 4000.0)
    pitched = shown(world, client, "acies_stab", 4003.0, image=True, pitch=-3.4)
    client = Client()
    rest(client, 4000.0)
    as_player = shown(world, client, "acies_stab", 4003.0, pitch=-3.4)
    check("an image pitched as a player: the animation poses its body exactly as the player's (head_pitch is read the same way)",
          (len(pitched) == len(as_player), next(((a.tick, key) for a, b in zip(pitched, as_player) for key in a.moved if abs(a.moved[key] - b.moved[key]) > 1e-9), None)),
          (True, None))
    client = Client()
    rest(client, 4000.0)
    up = shown(world, client, "acies_stab", 4003.0, image=True, pitch=-41.0)
    reached_apart = max(math.dist(a.hands["right"], b.hands["right"]) for a, b in zip(pitched, up))
    check("an image pitched 41 degrees up reaches elsewhere with its whole body: the double must hold a player's look pitch", reached_apart > 2.0, True)
    print(f"     the most a value of the mod's animation and landryl/body.py's ever differ: {max(apart):.1e} (pixels of the model, radians, ticks)")


def follows():
    if ANIMATION.pieces != 1:
        check("the animation runs", "the mod did not compile it", "compiled")
        return
    world = Game("test_gladius").world
    table = {}
    for name, grasp in BODY_ANIMATIONS.items():
        client = Client()
        rest(client, 500.0)
        frames = shown(world, client, name, 503.0)
        table[name] = gaps(frames, name)
        if grasp.spin:
            # at each frame of the spin the model is turned as the display is, but for whole turns
            aimed = [(frame.moved["root.ry"], math.radians(ANIMATIONS[name].aim(min(max(frame.since - AIM_LAG, 0.0), ANIMATIONS[name].end))[0])) for frame in frames
                     if 1 <= frame.since <= ANIMATIONS[name].end]
            check(f"{name}: the whole model turns with the aim of the display, all the way round",
                  (all(abs(math.remainder(turned - aim, math.tau)) < 1e-3 for turned, aim in aimed), max(turned for turned, _ in aimed) - min(turned for turned, _ in aimed) > 5.0), (True, True))
        else:
            check(f"{name}: the model is not turned as a whole", {round(frame.moved["root.ry"], 6) for frame in frames}, {0.0})
    check(f"standing, looking level, from the second tick of every animation to its last pose: a hand that holds is on its place on the weapon, to {NEAR:g} pixels of the model, "
          "or its arm is as long as an arm gets: it reaches for a hold that is out of its reach",
          {name: round(found.idle, 1) for name, found in table.items() if found.idle > NEAR}, {})
    check(f"and then the first hand is no more than {SHORT[0]:g} pixels short of its hold, the second one no more than {SHORT[1]:g}",
          {name: (round(found.first, 1), round(found.second, 1)) for name, found in table.items() if found.first > SHORT[0] or found.second > SHORT[1]}, {})
    attacks = ("acies_stab", "acies_stab_left", "gladius_sweep", "gladius_sweep_left", "gravis_swing", "hasta_thrust", "hasta_thrust_high", "telum_shot", "focus_bolt")
    check("in the attack of every weapon the first hand is on its hold to a pixel, and so is the second one while it holds (the one on the string of a bow reaches for it)",
          {name: (round(table[name].first, 1), round(table[name].second, 1)) for name in attacks if table[name].first > 1.0 or table[name].second > (SHORT[1] if BODY_ANIMATIONS[name].string else 1.0)}, {})
    alone = sorted(name for name, grasp in BODY_ANIMATIONS.items() if grasp.left is None and grasp.string is None or grasp.right is None)
    check("a dagger is in one hand, the hand of the side the stab comes from; a spear is thrown and caught with one; a bow that gestures with no arrow drawn is in the right hand alone; "
          "every other weapon has a place for each hand",
          (sorted({body_category(name) for name in alone}), [name for name in alone if body_category(name) != "acies"],
           sorted(name for name, grasp in BODY_ANIMATIONS.items() if grasp.right is None)),
          (["acies", "hasta", "telum"], ["hasta_catch", "hasta_throw", "telum_call", "telum_cut", "telum_plant", "telum_point"], ["acies_flurry_left", "acies_stab_left"]))
    print("     hand to hold in each animation, standing, looking level: the first hand at worst / the other hand at worst while it holds (pixels of the model: an arm is 4 wide and 12 long), "
          "and the share of the animation the other hand holds for")
    for category in CATEGORIES:
        print(f"       {category}: " + "   ".join(f"{name.partition('_')[2]} {found.first:.1f}/{found.second:.1f} {found.share:.0%}" for name, found in table.items() if body_category(name) == category))

    # --- the sweeps of the Gladius, as the pack plays them
    cd = cooldown(Game("test_gladius"))
    views = {**VIEWS, "looking 35 degrees down": {"pitch": 35.0}, "looking 35 degrees up": {"pitch": -35.0}, "looking 60 degrees down": {"pitch": 60.0}, "crouching, looking level": {"crouching": True}}
    sweeps = []
    for label, nodes, how in [(label, [], how) for label, how in views.items()] + [("the sweeps of Wide Arc, standing, looking level", ["wide_arc"], {})]:
        seen = watch(Game("test_gladius", nodes=nodes), Client(), ticks=3 * cd + 26, hold=2 * cd + 1, **how)
        worst, swing, after = {}, {}, {}
        for frame in seen:
            name = PLAYED.get(frame.move)
            # from the second tick of an attack (in the first the display may still glide from where it was) until the weapon is shown again
            if name in BODY_ANIMATIONS and len(frame.flags) > FLAG_NUMBER and frame.since >= 1:
                wanted = holds(name, frame.since, how.get("pitch", 0.0), how.get("yaw", 0.0), how.get("crouching", False))
                found = worst.setdefault(name, [0.0, 0.0])
                found[0] = max(found[0], math.dist(frame.hands["right"], wanted["right"]))
                if frame.holding["left"] > 0.99:
                    found[1] = max(found[1], math.dist(frame.hands["left"], wanted["left"]))
                if frame.since <= SWUNG:
                    swing[name] = max(swing.get(name, 0.0), math.dist(frame.hands["left"], wanted["left"]) if frame.holding["left"] > 0.99 else 99.0)
                elif frame.since >= ANIMATIONS[name].end + 1:
                    after[name] = max(after.get(name, 0.0), frame.holding["left"])
        sweeps.append((label, worst))
        if label == "standing, looking level":
            check("the sweeps of the Gladius as the pack plays them, one after the other: until the weapon is shown again the right hand is on the grip, to a pixel of the model; "
                  "in the sweep from the left too: the sword does not change hands",
                  (sorted(worst), [name for name, found in worst.items() if found[0] > 1.0]), (["gladius_sweep", "gladius_sweep_left"], []))
            check(f"and the sweep is swung with both hands: until tick {SWUNG} the left hand is on the end of the hilt, to a pixel",
                  (sorted(swing), [name for name, gap in swing.items() if gap > 1.0]), (["gladius_sweep", "gladius_sweep_left"], []))
            # the run ends on a sweep from the right: one that ends on the sweep from the left
            for frame in watch(Game("test_gladius"), Client(), ticks=2 * cd + 26, hold=cd + 1):
                name = PLAYED.get(frame.move)
                if name in BODY_ANIMATIONS and len(frame.flags) > FLAG_NUMBER and frame.since >= ANIMATIONS[name].end + 1:
                    after[name] = max(after.get(name, 0.0), frame.holding["left"])
            check("once the sword is back by the right side, too far out for two arms, the left hand has let go: it is in the right hand alone, as the game shows it afterwards",
                  after, {"gladius_sweep": 0.0, "gladius_sweep_left": 0.0})
    print("     the sweeps of the Gladius, the worst of each in pixels of the model: the right hand on the grip / the left hand, while it holds, on the end of the hilt")
    for label, worst in sweeps:
        print(f"       {label:58s}" + "   ".join(f"{name.replace('gladius_', '')} {found[0]:4.1f} / {found[1]:3.1f}" for name, found in sorted(worst.items())))


if __name__ == "__main__":
    wanted = sys.argv[1:]
    cases = [files, accepted, model, server, reads, same, follows]
    run(*[case for case in cases if not wanted or case.__name__ in wanted])
