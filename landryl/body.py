"""The body of a player during an attack (docs/combat): what the others see, on the clients
with the mods Entity Model Features and Entity Texture Features.

An attack is shown by an item display at the player's eyes (landryl/moves.py), made for the
player's own view. Seen from outside, the weapon moves in front of a body that keeps its arms
down. This module writes an animation of the player model for those two mods
(assets/minecraft/emf/cem/player.jem and player_slim.jem, `write_body`): during the attacks
and the abilities of every weapon (BODY_ANIMATIONS: every animation of landryl/moves.py but the
ones of a weapon that has left the hand) the hands hold the weapon the display shows, and the
torso turns and leans as far as that takes. The model stays the game's own: the files hold no
boxes, only the animation. Without the mods nobody reads them.

What the model knows. The server cannot talk to a model, but a model can read the NBT of its
entity, the held item included. So the weapon in the hand says it, in the flags of its
component minecraft:custom_model_data (weapons:move/begin, `body_flags`):
    flag 0     the weapon is hidden in the hand: a display shows it (landryl/assets.py)
    flag 1     turned over at each start of an attack that moves the body
    flags 2..  the number of its animation (BODY_ANIMATIONS, from 1; the lowest bit first)
The model starts a clock of its own when flag 1 turns, and from the clock it works out where
the display holds the weapon: the poses and the ticks the server plays (ANIMATIONS, `channels`),
turned by where the player looks. No arm is drawn by hand: a change to a pose in landryl/moves.py
moves the body with it. The mods read the NBT of an entity once a game tick, on the first
frame of the tick, which is also when a display starts to move to a new pose: the clock starts
at the beginning of that tick, not at the moment of the frame.

An image of a player (a mannequin: the Shadow Double) is drawn with the same model, and gets
what a player gets: during a move a weapon display of its own at its eyes, the weapon in its
hand hidden meanwhile (weapons:moves image_plays). The weapon says the same thing with the
same flags, read in equipment.mainhand of its NBT (HELD).

Model space (PlayerModel): pixels, x to the player's left, y down, z to the back, the origin
on the player's axis at the neck; a pixel is PIXEL blocks as drawn. A part turns about its
pivot around x, then y, then z (radians).

Which hand holds what (Grasp, GRASPS; to tune). A weapon is held as its category is: a dagger
in one hand (the hand of the side the stab comes from), a sword, an axe, a spear and a staff
in both (the designer: a swing is made with both hands on the weapon), a bow in the right
hand while the left one draws the string. Each hand has its place on the weapon, in blocks
along it from the grip. An arm that holds nothing is left to the game.

How the body follows (`program`; every limit is to tune).
  1. the holds of the two hands, from the display's frame to model space;
  2. the torso turns around the vertical (at most TWIST) to face the hold of the first hand
     (the right one when it holds, else the left one): two arms without elbows meet only in
     front of the chest. Where that hold is farther than the arm reaches from there, the
     torso turns the shoulder of that arm towards it by what is missing;
  3. the torso leans towards the holds (at most LEAN), its hips still, by what the arms still
     lack once they have slid a little out of the shoulders (EASY);
  4. each arm that holds points at its hold from its shoulder, slides in or out of the
     shoulder (SLIDE) for the last pixels, and grows a little (STRETCH) for a hold that is
     still out of its reach: where even that is not enough, the hand is short of its hold.
     While the display takes the weapon back to where it is left after an attack (by the
     right side, too far out for two arms), the second hand lets go little by little and its
     arm hangs as the game has it: the weapon is back in one hand, the one the game shows it
     in afterwards;
  5. the head moves with the torso;
  6. in an attack that goes all the way round (Grasp.spin) the whole model turns with the
     aim of the display, about the player's axis (the part `root`): the weapon stays before
     a body that spins.
The body gets into an attack and leaves it over a few ticks (BLEND_IN, BLEND_OUT), the torso
turns no faster than TURN_RATE: the body goes from one attack to the next, and back to what
the game does with it, without a jump.

An animation is a list of expressions the mod works out every frame, one per variable or part
value. They are built here as small trees (`Expression`) that are written as text for the mod
(`text`) and also worked out in Python (`value`, `Body`) with the arithmetic of the mod: 32-bit
numbers, the game's table of sines and its quick arc tangent (FUNCTIONS). The preview
(`body_preview`) so shows the pose the game will draw, and tools/check_body.py runs the mod's
own compiled animation beside this one and expects the same numbers.

The way the files are laid out (an entry on the root part that only animates, the held item
read with nbt(), the model left alone in the first-person hand) is the one of Fresh
Animations: Player by FreshLX; none of its files are used. The two packs cannot be used
together: each one brings its own player.jem.
"""

import json
import math
import struct
from dataclasses import dataclass, replace
from pathlib import Path
from typing import Any, NamedTuple

from PIL import Image, ImageDraw

from .hold import HOLD
from .item_icon import Matrix, Vector, _apply, _mul, _rotation
from .moves import ANIMATIONS, READY, SHIFT, Animation, Move, Pose, _quaternion, _slerp

__all__ = [
    "Grasp", "GRASPS", "BODY_ANIMATIONS", "NUMBER_BITS", "FLAG_HIDDEN", "FLAG_RESTART", "FLAG_NUMBER", "HELD", "FILES", "CHANNELS", "QUATERNION", "HAND",
    "SLIDE", "SAG", "TURN_SAG", "VARIABLE", "PARTS", "ARMS", "AWAY", "WRAP", "AIM_LAG", "animation_number", "body_number", "body_flags", "body_modifier", "channels",
    "channel_value", "turns", "held_at", "Expression", "text", "value", "names", "single", "program", "Body", "standing", "hand", "holds",
    "player_model", "write_body", "body_preview", "body_category",
]


class Grasp(NamedTuple):
    """How the hands hold the weapon in an animation. right, left: where each hand is, in
    blocks along the weapon from the grip (negative: towards the pommel); None: that arm
    holds nothing and is left to the game. The left hand may have two numbers: it holds
    anywhere between them, and slides along the weapon to stay near its shoulder (the hand
    that guides a shaft). string: the left hand draws the string of a bow instead: blocks
    behind the wood it is at each stage of the draw (landryl/hold.py PULL_STAGES, from the
    string at rest). spin: the whole body turns with the aim of the display (an attack that
    goes all the way round)."""

    right: float | None = 0.0
    left: float | tuple[float, float] | None = None
    string: tuple[float, ...] | None = None
    spin: bool = False


# how a weapon of each category is held (to tune): the animations of a category but the ones of OTHER_GRASPS
GRASPS = {
    "acies": Grasp(0.0),
    "gladius": Grasp(0.0, -0.15),  # the left hand on the end of the hilt
    "gravis": Grasp(-0.26, (-0.16, 0.80)),  # the right hand at the end of the haft, the left one anywhere up it
    "hasta": Grasp(-0.22, (-0.08, 0.60)),  # the right hand behind, the left one ahead: it guides the shaft
    "telum": Grasp(0.0, string=(0.22, 0.30, 0.40, 0.50)),
    "focus": Grasp(0.0, (-0.40, -0.12)),  # the left hand under the right one
}
OTHER_GRASPS = {
    # the stabs of the other hand
    "acies_stab_left": Grasp(None, 0.0), "acies_flurry_left": Grasp(None, 0.0),
    # all the way round
    "gladius_spin": GRASPS["gladius"]._replace(spin=True), "gladius_land": GRASPS["gladius"]._replace(spin=True),
    "gravis_spin": GRASPS["gravis"]._replace(spin=True),
    # thrown with one hand, and caught with it
    "hasta_throw": Grasp(0.0), "hasta_catch": Grasp(0.0),
    # thrust out to the full length of the arms: held by its end
    "hasta_long": Grasp(-0.52, (-0.40, 0.40)), "hasta_charge": Grasp(-0.52, (-0.40, 0.40)),
    # held across the body to block: the left hand anywhere along the flat of the blade
    "gladius_guard": Grasp(0.0, (-0.15, 0.80)),
    # the gestures of the Telum abilities: no arrow is drawn, so the left hand does not reach
    # for the string: the bow is in the right hand alone, the left arm the game's
    "telum_point": Grasp(0.0), "telum_call": Grasp(0.0), "telum_cut": Grasp(0.0), "telum_plant": Grasp(0.0),
}
# the animations that leave the body alone: the weapon has left the hand, its display flies away from the player
NO_BODY = ("hasta_flight",)
# the animations (ANIMATIONS) that move the body, and how the weapon is held in each. The number of an animation is its place + 1
BODY_ANIMATIONS = {name: OTHER_GRASPS.get(name, GRASPS[name.partition("_")[0]]) for name in ANIMATIONS if name not in NO_BODY}
NUMBER_BITS = len(BODY_ANIMATIONS).bit_length()
FLAG_HIDDEN, FLAG_RESTART, FLAG_NUMBER = 0, 1, 2  # places in the flags of minecraft:custom_model_data
# the flags in the NBT of who holds the weapon, as the mods read it: a player (the stack of the hand, as the game saves it for a test of NBT), an image of one (a mannequin)
HELD = ("SelectedItem.components.minecraft:custom_model_data.flags", "equipment.mainhand.components.minecraft:custom_model_data.flags")
FILES = ("player", "player_slim")  # assets/minecraft/emf/cem/<name>.jem: the two shapes of the player model

# the player model and how the game draws it (PlayerModel, HumanoidModel, AvatarRenderer)
PIXEL = 0.9375 / 16  # blocks
EYES = -3.632  # y of the eyes of a standing player: 1.62 blocks above the feet
EYES_CROUCH = 3.84 / 4.2  # a crouching player's head is 4.2 lower in the model and the eyes 3.84: this per pixel of the head
SIDE = 5.0  # the pivot of an arm from the axis
DROP = 2.0  # and below the neck
HIPS = 12.0  # the hips below the neck (the pivot of the body)
WRAP = 27720  # ticks after which the clock of the mod starts again (EMFMath.getTime)
AIM_LAG = 1  # ticks the display takes to turn where the server put it (teleport_duration, weapons:move/display/setup)

# to tune
HAND = 9.0  # pixels down an arm from its pivot to where the hand holds the grip (the arm ends at 10)
TWIST = 50.0  # degrees the torso turns to either side
LEAN = 16.0  # degrees the torso leans
SLIDE = (2.0, 3.0)  # pixels an arm slides into and out of the shoulder (out: its top end, 2 above the pivot, hides it)
STRETCH = 0.3  # of its length an arm that holds grows at most, for a hold it cannot get to otherwise (0: never)
NEAR = 4.0  # pixels: a grip nearer to the player's axis than this turns the torso less and less
EASY = 1.0  # pixels the arms slide out of the shoulders before the torso leans for them
SPARE = 0.25  # pixels of that slide the turn of the torso leaves unused
BLEND_IN = 1.0  # ticks for the body to get into an attack
BLEND_OUT = 3.0  # and to leave it: the weapon is back in the hand
TURN_RATE = 60.0  # degrees per tick the torso turns at most
LEAN_RATE = 20.0  # and leans
LEAD = 0.0  # ticks the body is ahead of its clock: positive when it is seen late on the weapon
SAG = 0.002  # blocks a hold may be off the arc it goes along while the weapon turns, half a block from the grip
TURN_SAG = math.degrees(SAG / 0.5)  # degrees the turn of the weapon may be off, between two of the moments it is worked out for

VARIABLE = "var.ww_"  # the variables the animation keeps for each player
QUATERNION = ("qx", "qy", "qz", "qw")
# of the display: the grip (blocks: left, up, ahead), the aim (degrees: right, down), the turn of the weapon (a quaternion: x, y, z, w) and
# its size; of the hands: where the right one and the left one hold (blocks along the weapon from the grip), how far behind the weapon the
# left one is (the string of a bow), how much each holds (1: it holds, 0: it holds nothing); whether the whole body turns with the aim
# (1 or 0)
CHANNELS = ("hx", "hy", "hz", "ay", "ap", *QUATERNION, "sc", "ro", "lo", "lb", "rh", "lh", "tb")
ARMS = ("right", "left")
AWAY = ("is_first_person_hand", "is_in_gui", "is_swimming", "is_gliding", "is_crawling")  # truths of the mod: the model is not the upright player in the world


def body_category(name: str) -> str:
    """The weapon category of an animation."""
    return name.partition("_")[0]


# ------------------------------------------------------------------ what the server says
def animation_number(name: str) -> int:
    """The number of an animation of the body (BODY_ANIMATIONS), 0: it does not move the body."""
    return list(BODY_ANIMATIONS).index(name) + 1 if name in BODY_ANIMATIONS else 0


def body_number(move: Move) -> int:
    """The number of the animation of the body a move plays, 0: none."""
    return animation_number(move.animation or move.name)


def body_flags(number: int, restart: int) -> list[bool]:
    """The flags of the weapon in the hand at the start of an attack that moves the body:
    hidden (a display shows the weapon), the flag that turns over, the number in bits."""
    return [True, bool(restart), *(bool(number >> bit & 1) for bit in range(NUMBER_BITS))]


def body_modifier(number: int, restart: int) -> dict[str, Any]:
    """The item modifier weapons:move/body/<number>_<restart>."""
    return {"function": "minecraft:set_components", "components": {"minecraft:custom_model_data": {"flags": body_flags(number, restart)}}}


# ------------------------------------------------------------------ what the display does
class Ramp(NamedTuple):
    """A value grows by `change` from tick `start`, over `duration` ticks."""

    start: float
    duration: float
    change: float


Turn = tuple[float, float, float, float]


def _facing(first: Turn, second: Turn) -> Turn:
    """`second`, with the sign that keeps it on the side of `first` (a quaternion and its
    negative are the same turn)."""
    return second if sum(a * b for a, b in zip(first, second)) >= 0 else tuple(-part for part in second)


def _between(first: Turn, second: Turn) -> float:
    """Degrees between two turns."""
    return 2 * math.degrees(math.acos(min(1.0, abs(sum(a * b for a, b in zip(first, second))))))


def _straight(first: Turn, second: Turn, share: float) -> Turn:
    """Between two turns, each number on its own, made a unit quaternion again: what the
    animation works out (`program`)."""
    mixed = [a + (b - a) * share for a, b in zip(first, second)]
    size = math.sqrt(sum(part * part for part in mixed))
    return tuple(part / size for part in mixed)


def turns(animation: Animation) -> list[tuple[float, Turn]]:
    """The turn of the weapon through an animation, as moments (tick, quaternion) between
    which each number of the quaternion goes straight. The display turns from a pose to the
    next by the shortest way at an even speed (Animation.state): each such move is cut into
    pieces short enough for the straight way to stay within TURN_SAG degrees of it. Each
    quaternion has the sign that keeps it on the side of the one before."""
    moments = [(0.0, _quaternion(animation.keys[0][1].rotation))]
    for start, duration, before, after in animation._legs():
        if before.rotation == after.rotation:
            continue  # the weapon waits, turned as it is (a wait of the first tick is over when the next move starts, on that tick too)
        first = _facing(moments[-1][1], _quaternion(before.rotation))
        last = _facing(first, _quaternion(after.rotation))
        if start > moments[-1][0]:
            moments.append((float(start), first))
        for count in range(1, 65):
            cut = [_slerp(first, last, piece / count) for piece in range(count + 1)]
            sag = max(_between(_straight(cut[piece], cut[piece + 1], share), _slerp(first, last, (piece + share) / count))
                      for piece in range(count) for share in (0.25, 0.5, 0.75))
            if sag <= TURN_SAG:
                break
        for piece in range(1, count + 1):
            moments.append((start + duration * piece / count, _facing(moments[-1][1], cut[piece])))
    return moments


def _drawn(animation: Animation, string: tuple[float, ...], tick: float) -> float:
    """Blocks behind the wood of a bow the hand on its string is at a tick: it goes evenly to
    where the string is at the stage of the draw of each pose."""
    behind = string[animation.keys[0][1].stage]
    for start, duration, before, after in animation._legs():
        behind += (string[after.stage] - string[before.stage]) * min(max((tick - start) / duration, 0.0), 1.0)
    return behind


def _left_in(pose: Pose, grasp: Grasp) -> float:
    """Blocks along the weapon from the grip the left hand holds it at in a pose. A hand that
    slides is at the point of its stretch of the weapon nearest to the left shoulder of a
    player who stands and looks level."""
    if grasp.left is None or isinstance(grasp.left, (int, float)):
        return float(grasp.left or 0.0)
    aim = _mul(_rotation("y", -pose.aim[0]), _rotation("x", pose.aim[1]))
    grip, axis = _apply(aim, pose.hand), _apply(aim, _apply(pose.rotation, (0.0, 1.0, 0.0)))
    shoulder = (SIDE * PIXEL, (EYES - DROP) * PIXEL, 0.0)  # in the frame of the display: blocks to the left, up, ahead of the eyes
    nearest = sum((have - at) * way for have, at, way in zip(shoulder, grip, axis)) / pose.scale
    return min(max(nearest, grasp.left[0]), grasp.left[1])


def _left_at(animation: Animation, grasp: Grasp, tick: float) -> float:
    """Blocks along the weapon the left hand holds it at, at a tick: it slides evenly from
    its place in a pose to its place in the next."""
    along = _left_in(animation.keys[0][1], grasp)
    for start, duration, before, after in animation._legs():
        along += (_left_in(after, grasp) - _left_in(before, grasp)) * min(max((tick - start) / duration, 0.0), 1.0)
    return along


def held_at(name: str, tick: float) -> dict[str, Vector | None]:
    """Where each hand holds the weapon at a tick of an animation of BODY_ANIMATIONS, from the
    grip, in the frame of the display (blocks: left, up, ahead); None: the hand holds
    nothing. Worked out from the animation itself (Animation.state), not from `channels`."""
    animation, grasp = ANIMATIONS[name], BODY_ANIMATIONS[name]
    state = animation.state(tick)

    def at(along: float, behind: float = 0.0) -> Vector:
        return tuple(part * state.scale for part in _apply(state.rotation, (0.0, along, -behind)))

    left = at(0.0, _drawn(animation, grasp.string, tick)) if grasp.string else None if grasp.left is None else at(_left_at(animation, grasp, tick))
    return {"right": None if grasp.right is None else at(grasp.right), "left": left}


def _rest(category: str) -> Pose | None:
    """The pose a weapon of a category is left in after an attack, as the animations have it
    (landryl/moves.py READY, SHIFT); None: it has none (a bow stays drawn)."""
    if category not in READY:
        return None
    return replace(READY[category], hand=tuple(a + b for a, b in zip(READY[category].hand, SHIFT.get(category, (0.0, 0.0, 0.0)))))


def lets_go(name: str) -> tuple[int, int] | None:
    """(tick, ticks) of the move of the display over which the second hand lets go of the
    weapon in an animation of BODY_ANIMATIONS: its last one, when both hands hold and it
    takes the weapon back to where a weapon of the category is left after an attack. None:
    the second hand holds to the end."""
    animation, grasp = ANIMATIONS[name], BODY_ANIMATIONS[name]
    both = grasp.right is not None and (grasp.left is not None or grasp.string is not None)
    start, duration, _, last = animation._legs()[-1]
    return (start, duration) if both and replace(last, aim=(0, 0)) == _rest(body_category(name)) else None


def takes_hold(name: str) -> tuple[int, int] | None:
    """(tick, ticks) of the move of the display over which the second hand takes hold of the
    weapon in an animation of BODY_ANIMATIONS: its first one, when both hands hold and the
    animation starts where a weapon of the category is left after an attack (a weapon that is
    raised from there). None: the second hand holds from the start."""
    animation, grasp = ANIMATIONS[name], BODY_ANIMATIONS[name]
    both = grasp.right is not None and (grasp.left is not None or grasp.string is not None)
    start, duration, first, _ = animation._legs()[0]
    return (start, duration) if both and replace(first, aim=(0, 0)) == _rest(body_category(name)) else None


def channels(name: str) -> dict[str, tuple[float, list[Ramp]]]:
    """Each value of CHANNELS during an animation of BODY_ANIMATIONS, by the tick of the
    client: where it starts and how it changes. The grip and the size change as the display
    interpolates its transformation (Animation.state); so does the turn of the weapon, cut
    into straight pieces (`turns`); the aim is the one of the server AIM_LAG ticks before
    (Animation.aim); the hand on the string of a bow goes with the draw (`_drawn`); the
    second hand lets go while the weapon is taken back to rest (`lets_go`)."""
    animation, grasp = ANIMATIONS[name], BODY_ANIMATIONS[name]
    first = animation.keys[0][1]
    moments = turns(animation)
    starts = {
        "hx": first.hand[0], "hy": first.hand[1], "hz": first.hand[2], "ay": first.aim[0], "ap": first.aim[1], **dict(zip(QUATERNION, moments[0][1])),
        "sc": first.scale, "ro": grasp.right or 0.0, "lo": _left_in(first, grasp), "lb": grasp.string[first.stage] if grasp.string else 0.0,
        "rh": float(grasp.right is not None), "lh": float((grasp.left is not None or grasp.string is not None) and not takes_hold(name)),
        "tb": float(grasp.spin),
    }
    found: dict[str, tuple[float, list[Ramp]]] = {channel: (float(starts[channel]), []) for channel in CHANNELS}

    def ramp(channel: str, start: float, duration: float, change: float):
        if abs(change) > 1e-9:
            found[channel][1].append(Ramp(start, duration, change))

    for start, duration, before, after in animation._legs():
        for axis, channel in enumerate(CHANNELS[:3]):
            ramp(channel, start, duration, after.hand[axis] - before.hand[axis])
        ramp("sc", start, duration, after.scale - before.scale)
        ramp("lo", start, duration, _left_in(after, grasp) - _left_in(before, grasp))
        if grasp.string:
            ramp("lb", start, duration, grasp.string[after.stage] - grasp.string[before.stage])
    for (moment, turn), (then, turned) in zip(moments, moments[1:]):
        for axis, channel in enumerate(QUATERNION):
            ramp(channel, moment, then - moment, turned[axis] - turn[axis])
    for (before_tick, before), (tick, pose) in zip(animation.keys, animation.keys[1:]):
        for axis, channel in enumerate(CHANNELS[3:5]):
            ramp(channel, before_tick + AIM_LAG, tick - before_tick, pose.aim[axis] - before.aim[axis])
    if takes_hold(name):
        ramp("lh", *takes_hold(name), 1.0)
    if lets_go(name):
        ramp("lh", *lets_go(name), -1.0)
    return found


def channel_value(channel: tuple[float, list[Ramp]], tick: float) -> float:
    start, ramps = channel
    return start + sum(ramp.change * min(max((tick - ramp.start) / ramp.duration, 0.0), 1.0) for ramp in ramps)


# ------------------------------------------------------------------ expressions
class Expression:
    """A number, or a truth, the mod works out: see `text` and `value`."""

    def __add__(self, other): return _operation("+", self, other)
    def __radd__(self, other): return _operation("+", other, self)
    def __sub__(self, other): return _operation("-", self, other)
    def __rsub__(self, other): return _operation("-", other, self)
    def __mul__(self, other): return _operation("*", self, other)
    def __rmul__(self, other): return _operation("*", other, self)
    def __truediv__(self, other): return _operation("/", self, other)
    def __rtruediv__(self, other): return _operation("/", other, self)
    def __neg__(self): return _operation("*", self, -1)


@dataclass(frozen=True, eq=True)
class Number(Expression):
    value: float


@dataclass(frozen=True, eq=True)
class Name(Expression):
    """A value the mod gives (time, head_yaw, body.rx) or keeps for the player (var.*)."""

    name: str
    truth: bool = False


@dataclass(frozen=True, eq=True)
class Flag(Expression):
    """Whether a flag of the weapon in the hand is set: the mod's function nbt, a test of the
    NBT of the entity. where: which of HELD (0: a player, 1: an image of one)."""

    flag: int
    where: int = 0
    truth = True

    @property
    def name(self) -> str:
        return f"nbt({HELD[self.where]}.{self.flag},1)"


@dataclass(frozen=True, eq=True)
class Operation(Expression):
    sign: str
    left: Expression
    right: Expression


@dataclass(frozen=True, eq=True)
class Negative(Expression):
    inner: Expression


@dataclass(frozen=True, eq=True)
class Call(Expression):
    name: str
    arguments: tuple[Expression, ...]


@dataclass(frozen=True, eq=True)
class Choice(Expression):
    """The value of the first test that holds: if(test, value, test, value, ..., otherwise)."""

    cases: tuple[tuple[Expression, Expression], ...]
    otherwise: Expression


ARITHMETIC = {"+": lambda a, b: a + b, "-": lambda a, b: a - b, "*": lambda a, b: a * b, "/": lambda a, b: a / b}
TESTS = {
    "==": lambda a, b: a == b, "!=": lambda a, b: a != b, ">": lambda a, b: a > b, ">=": lambda a, b: a >= b,
    "<": lambda a, b: a < b, "<=": lambda a, b: a <= b, "&&": lambda a, b: a and b, "||": lambda a, b: a or b,
}
SINGLE = struct.Struct("f")
LONG, DOUBLE = struct.Struct(">q"), struct.Struct(">d")
SINES = 65536  # entries of the game's table of sines (Mth.sin): the sin and cos of the mod read it
ARCS = [math.asin(place / 256) for place in range(257)]  # the tables of the game's arc tangent (Mth.atan2)
BIAS = DOUBLE.unpack(LONG.pack(4805340802404319232))[0]


def single(number: float) -> float:
    """The number as the mod holds it: a 32-bit float."""
    return SINGLE.unpack(SINGLE.pack(number))[0]


def _sine(angle: float, quarter: int = 0) -> float:
    """Mth.sin (quarter 0) and Mth.cos (a quarter of the table on)."""
    return math.sin((int(angle * 10430.378350470453 + quarter) & (SINES - 1)) * math.tau / SINES)


def _arc_tangent(y: float, x: float) -> float:
    """Mth.atan2: the angle of (x, y), from a table and one step of correction."""
    squares = x * x + y * y
    below, behind = y < 0, x < 0
    y, x = abs(y), abs(x)
    steep = y > x
    if steep:
        y, x = x, y
    # Mth.fastInvSqrt: about 1 / sqrt(squares)
    root = DOUBLE.unpack(LONG.pack(6910469410427058090 - (LONG.unpack(DOUBLE.pack(squares))[0] >> 1)))[0]
    root *= 1.5 - 0.5 * squares * root * root
    y, x = y * root, x * root
    biased = BIAS + y  # so large that only the 256ths of y are left
    place = LONG.unpack(DOUBLE.pack(biased))[0] & 0xFFFFFFFF
    rest = y * math.cos(ARCS[place]) - x * (biased - BIAS)
    angle = ARCS[place] + (6 + rest * rest) * rest * 0.16666666666666666
    if steep:
        angle = 1.5707963267948966 - angle
    if behind:
        angle = 3.141592653589793 - angle
    return -angle if below else angle


# the functions of the mod the animation uses, as the mod works them out (MethodRegistry, ASMHelper); value() makes 32-bit numbers of the results
FUNCTIONS = {
    "sin": _sine, "cos": lambda angle: _sine(angle, SINES // 4), "acos": math.acos, "atan2": _arc_tangent,
    "torad": lambda degrees: degrees * single(math.pi / 180), "floor": math.floor, "sqrt": lambda number: math.sqrt(number) if number > 0 else 0.0,
    "clamp": lambda number, low, high: min(max(number, low), high), "max": max, "min": min,
}
DIGITS = 6  # decimals of a number written in an expression


def _number(number: float) -> "Number":
    """A number as it is written: the Python side reads the same one as the mod."""
    return Number(round(float(number), DIGITS))


def _expression(thing) -> Expression:
    return thing if isinstance(thing, Expression) else _number(thing)


def _operation(sign: str, left, right) -> Expression:
    """left sign right, worked out now where it can be."""
    left, right = _expression(left), _expression(right)
    a = left.value if isinstance(left, Number) else None
    b = right.value if isinstance(right, Number) else None
    if a is not None and b is not None:
        return _number(ARITHMETIC[sign](a, b))
    if sign == "+":
        if a == 0:
            return right
        if b == 0:
            return left
        if b is not None and b < 0:
            return Operation("-", left, Number(-b))
        if isinstance(right, Negative):
            return Operation("-", left, right.inner)
    if sign == "-":
        if b == 0:
            return left
        if a == 0:
            return _operation("*", right, -1)
        if b is not None and b < 0:
            return Operation("+", left, Number(-b))
        if isinstance(right, Negative):
            return Operation("+", left, right.inner)
    if sign == "*":
        if a == 0 or b == 0:
            return Number(0.0)
        if a == 1:
            return right
        if b == 1:
            return left
        if a == -1 or b == -1:
            inner = right if a == -1 else left
            return inner.inner if isinstance(inner, Negative) else Negative(inner)
    if sign == "/":
        if a == 0:
            return Number(0.0)
        if b == 1:
            return left
    return Operation(sign, left, right)


def call(name: str, *arguments) -> Expression:
    found = tuple(_expression(argument) for argument in arguments)
    if all(isinstance(argument, Number) for argument in found):
        return _number(FUNCTIONS[name](*(argument.value for argument in found)))
    return Call(name, found)


def test(sign: str, left, right) -> Expression:
    return Operation(sign, _expression(left), _expression(right))


def either(*tests: Expression) -> Expression:
    found = tests[0]
    for other in tests[1:]:
        found = Operation("||", found, other)
    return found


def choose(when: Expression, then, otherwise) -> Expression:
    return Choice(((when, _expression(then)),), _expression(otherwise))


def _digits(number: float) -> str:
    """A number as the mod reads one: no exponent, a digit before the point."""
    written = f"{number:.{DIGITS}f}".rstrip("0").rstrip(".")
    return "0" if written in ("-0", "") else written


def text(expression: Expression) -> str:
    """The expression as the mod reads it."""
    e = expression
    if isinstance(e, Number):
        return _digits(e.value)
    if isinstance(e, (Name, Flag)):
        return e.name
    if isinstance(e, Operation):
        return f"({text(e.left)}{e.sign}{text(e.right)})"
    if isinstance(e, Negative):
        return f"-{text(e.inner)}"
    if isinstance(e, Call):
        return f"{e.name}({','.join(text(argument) for argument in e.arguments)})"
    parts = [text(part) for case in e.cases for part in case]
    return f"if({','.join([*parts, text(e.otherwise)])})"


def value(expression: Expression, given: dict[str, float | bool]) -> float | bool:
    """The expression worked out as the mod does, in 32-bit numbers: `given` has every name
    it reads, as 32-bit numbers too."""
    e = expression
    if isinstance(e, Number):
        return single(e.value)
    if isinstance(e, (Name, Flag)):
        return given[e.name]
    if isinstance(e, Operation):
        left, right = value(e.left, given), value(e.right, given)
        return single(ARITHMETIC[e.sign](left, right)) if e.sign in ARITHMETIC else TESTS[e.sign](left, right)
    if isinstance(e, Negative):
        return -value(e.inner, given)
    if isinstance(e, Call):
        return single(FUNCTIONS[e.name](*(value(argument, given) for argument in e.arguments)))
    for when, then in e.cases:
        if value(when, given):
            return value(then, given)
    return value(e.otherwise, given)


def names(expression: Expression) -> set[tuple[str, bool]]:
    """(name, whether it is a truth) of everything the expression reads."""
    e = expression
    if isinstance(e, Number):
        return set()
    if isinstance(e, (Name, Flag)):
        return {(e.name, e.truth)}
    if isinstance(e, Operation):
        return names(e.left) | names(e.right)
    if isinstance(e, Negative):
        return names(e.inner)
    if isinstance(e, Call):
        return set().union(*(names(argument) for argument in e.arguments))
    return set().union(names(e.otherwise), *(names(part) for case in e.cases for part in case))


# ------------------------------------------------------------------ the animation
STILL = (Number(0.0), Number(1.0))  # sine and cosine of no turn


def _turned(point, turns):
    """A point of a part (from its pivot) once the part is turned, as the game turns one:
    around x, then y, then z. turns: (sine, cosine) of the three angles."""
    x, y, z = (_expression(part) for part in point)
    (sin_x, cos_x), (sin_y, cos_y), (sin_z, cos_z) = turns
    y, z = y * cos_x - z * sin_x, y * sin_x + z * cos_x
    x, z = x * cos_y + z * sin_y, z * cos_y - x * sin_y
    x, y = x * cos_z - y * sin_z, x * sin_z + y * cos_z
    return x, y, z


def _played(name: str, playing: Expression, tick: Expression, known: dict[str, dict[str, tuple[float, list[Ramp]]]]) -> Expression:
    """A value of CHANNELS of the animation whose number is `playing`, at a tick. known: the
    channels of each animation. The animations that give the value the same way share a case,
    and the way most of them give it is the last one, with no test."""
    cases: list[tuple[list[int], Expression]] = []
    for place, animation in enumerate(BODY_ANIMATIONS):
        start, ramps = known[animation][name]
        found: Expression = _number(start)
        for ramp in ramps:
            found = found + call("clamp", (tick - ramp.start) / ramp.duration, 0, 1) * ramp.change
        for numbers, same in cases:
            if same == found:
                numbers.append(place + 1)
                break
        else:
            cases.append(([place + 1], found))
    most = max(cases, key=lambda case: len(case[0]))
    others = [case for case in cases if case is not most]
    if not others:
        return most[1]
    return Choice(tuple((either(*(test("==", playing, number) for number in numbers)), found) for numbers, found in others), most[1])


def program() -> list[tuple[str, Expression]]:
    """The animation: what each variable (var.ww_*) and each value of a part becomes, in this
    order, every frame the player is drawn. A variable that is read before the line that sets
    it still has its value of the frame before (0 on the first)."""
    lines: list[tuple[str, Expression]] = []

    def kept(name: str) -> Name:
        return Name(VARIABLE + name)

    def let(name: str, expression) -> Name:
        if any(key == VARIABLE + name for key, _ in lines):
            raise ValueError(f"the variable {name} is set twice")
        lines.append((VARIABLE + name, _expression(expression)))
        return kept(name)

    def spin(name: str, angle) -> tuple[Name, Name]:
        """Sine and cosine of an angle."""
        return let(f"{name}_s", call("sin", angle)), let(f"{name}_c", call("cos", angle))

    def since(now: Expression, then: Expression) -> Expression:
        return choose(test(">=", now, then), now - then, now - then + WRAP)

    def flag(place: int) -> Expression:
        """1 when a flag of the weapon in the hand is set: of a player, or of an image of one."""
        return choose(either(*(Flag(place, where) for where in range(len(HELD)))), 1, 0)

    # --- the clock: ticks, with the part of the tick the frame is at
    now = let("now", Name("time"))
    passed = let("dt", call("clamp", since(now, kept("last")), 0, 40))
    let("last", now)

    def eased(name: str, wanted) -> Name:
        """A share that goes to 1 over BLEND_IN ticks and back to 0 over BLEND_OUT."""
        return let(name, call("clamp", kept(name) + call("clamp", wanted - kept(name), -passed / BLEND_OUT, passed / BLEND_IN), 0, 1))

    def limited(name: str, wanted, rate: float, fresh: Expression) -> Name:
        """An angle that follows `wanted` no faster than `rate` degrees a tick; at once when `fresh`."""
        step = passed * math.radians(rate)
        return let(name, choose(fresh, wanted, kept(name) + call("clamp", wanted - kept(name), -step, step)))

    # --- what the weapon in the hand says: the number of the animation (0: none), flag 1
    number: Expression = Number(0.0)
    for bit in range(NUMBER_BITS):
        number = number + flag(FLAG_NUMBER + bit) * (1 << bit)
    number = let("n", number)
    on = let("on", choose(test("&&", test(">=", number, 1), test("<=", number, len(BODY_ANIMATIONS))), 1, 0))
    turn = let("bit", flag(FLAG_RESTART))
    # an attack starts: flag 1 turned, or the body was not in one
    new = let("new", choose(test("&&", test("==", on, 1), either(test("!=", turn, kept("bit0")), test("==", kept("on0"), 0))), 1, 0))
    # the display was there already: for one tick it glides from where it was to the first pose
    glide = let("glide", choose(test("==", new, 1), kept("on0"), kept("glide")))
    before = {name: let(f"p_{name}", choose(test("==", new, 1), kept(name), kept(f"p_{name}"))) for name in CHANNELS}
    start = let("t0", choose(test("==", new, 1), call("floor", now), kept("t0")))
    # the last animation stays while the body leaves it
    playing = let("a", choose(test("==", on, 1), number, kept("a")))
    let("bit0", turn)
    let("on0", on)
    tick = let("s", since(now, start) + LEAD)

    # --- the display at this tick, and how the hands hold the weapon
    known = {name: channels(name) for name in BODY_ANIMATIONS}
    played = {name: let(f"f_{name}", _played(name, playing, tick, known)) for name in CHANNELS}
    # the turn the weapon was left at may be written with the other sign: the same turn, but the way from it would go the long way round
    side = let("qs", choose(test("<", sum((before[name] * played[name] for name in QUATERNION), Number(0.0)), 0), -1, 1))
    shown = {}
    for name in CHANNELS:
        was = before[name] * side if name in QUATERNION else before[name]
        shown[name] = let(name, choose(test("==", glide, 1), was + (played[name] - was) * call("clamp", tick, 0, 1), played[name]))

    # --- how far the body is in the attack; not at all where the model is not the upright
    # player seen from outside
    fresh = test("<=", let("w0", kept("w")), 0)  # the body was not in an attack the frame before
    away = either(*(Name(name, True) for name in AWAY))
    k = let("k", choose(away, 0, eased("w", on)))

    # --- 6. an attack that goes all the way round: the whole model turns with the aim, by
    # the degrees left of it once the whole turns are taken out (between -180 and 180)
    round_about = shown["ay"] * shown["tb"]
    whole = let("spin", (round_about - call("floor", (round_about + 180) / 360) * 360) * k)

    # --- 1. the holds of the two hands in model space. The weapon is turned in the frame of
    # the display: where its length (`along`) and its leading side (`ahead`) point
    size = let("qn", call("max", call("sqrt", sum((shown[name] * shown[name] for name in QUATERNION), Number(0.0))), 0.01))
    qx, qy, qz, qw = (let(f"u{name[1]}", shown[name] / size) for name in QUATERNION)
    along = (let("yx", (qx * qy - qz * qw) * 2), let("yy", 1 - (qx * qx + qz * qz) * 2), let("yz", (qy * qz + qx * qw) * 2))
    ahead = (let("zx", (qx * qz + qy * qw) * 2), let("zy", (qy * qz - qx * qw) * 2), let("zz", 1 - (qx * qx + qy * qy) * 2))
    up_right, up_left, behind = let("or", shown["ro"] * shown["sc"]), let("ol", shown["lo"] * shown["sc"]), let("ob", shown["lb"] * shown["sc"])
    grip = (shown["hx"], shown["hy"], shown["hz"])
    held_right = tuple(let(f"hr{axis}", grip[place] + along[place] * up_right) for place, axis in enumerate("xyz"))
    held_left = tuple(let(f"hl{axis}", grip[place] + along[place] * up_left - ahead[place] * behind) for place, axis in enumerate("xyz"))
    # the display is at the eyes, turned by the view and the aim; the model by the spin
    pitch = spin("pitch", call("torad", Name("head_pitch") + shown["ap"]))
    yaw = spin("yaw", call("torad", Name("head_yaw") + shown["ay"] - whole))
    eyes = EYES + Name("head.ty") * EYES_CROUCH

    def seen(name: str, point) -> tuple[Name, Name, Name]:
        """A point of the display's frame (blocks to the left, up, ahead) in model space."""
        left, high, front = point
        up = let(f"{name}up", high * pitch[1] - front * pitch[0])
        forward = let(f"{name}fw", high * pitch[0] + front * pitch[1])
        return (let(f"{name}x", (left * yaw[1] - forward * yaw[0]) / PIXEL), let(f"{name}y", eyes - up / PIXEL),
                let(f"{name}z", -(left * yaw[0] + forward * yaw[1]) / PIXEL))

    grip_at, other_at = seen("g", held_right), seen("g2", held_left)
    # the first hand: the right one when it holds, else the left one
    first = let("pr", choose(test(">=", shown["rh"], 0.5), 1, 0))
    way = let("side", first * 2 - 1)  # 1: the first shoulder is the right one, -1: the left one
    px, py, pz = (let(f"p{axis}", other_at[place] + (grip_at[place] - other_at[place]) * first) for place, axis in enumerate("xyz"))

    # --- 2. the torso turns around the vertical. Seen from above the first hold is `reach`
    # from the axis, `bearing` to the right of straight ahead; a shoulder goes round the axis
    # at SIDE, a quarter turn from where the chest looks
    body_rx = let("b_rx", Name("body.rx"))
    body_ry = let("b_ry", Name("body.ry"))
    game = (spin("bx", body_rx), spin("by", body_ry), STILL)  # the torso as the game turned it
    pivot = {arm: [Name(f"{arm}_arm.t{axis}") for axis in "xyz"] for arm in ARMS}  # the shoulders, as the game put them
    reach = let("reach", call("sqrt", px * px + pz * pz))
    bearing = let("bear", call("atan2", -px, -pz))
    below = let("below", py - (pivot["left"][1] + (pivot["right"][1] - pivot["left"][1]) * first))
    span, most = HIPS - DROP, math.radians(LEAN)  # from the hips to the shoulders, and the most the torso leans
    # the chest faces the hold, for the two arms to reach it; each shoulder is then `square`
    # from it, nearer once the torso leans as it will have to
    square = let("sq", call("sqrt", reach * reach + SIDE * SIDE + below * below))
    nearer = let("near", call("max", reach - span * call("clamp", (square - HAND - EASY) * square / call("max", reach * span, 0.01), 0, most), 0.01))

    def opening(arm: float) -> Expression:
        """The angle at the axis, seen from above, between the hold and a shoulder that is `arm` from it."""
        level = call("max", arm * arm - below * below, 0)  # the square of what the arm covers level
        return call("acos", call("clamp", (nearer * nearer + SIDE * SIDE - level) / (nearer * (2 * SIDE)), -1, 1))

    # where the hold is farther than the first arm reaches from there, its shoulder goes
    # towards it by what is missing (and away from a hold that is too near)
    lead = let("lead", call("max", math.pi / 2 - opening(HAND + SLIDE[1] - SPARE), 0) + call("min", math.pi / 2 - opening(HAND - SLIDE[0] + SPARE), 0))
    wanted = let("twist", call("clamp", bearing - lead * way, -math.radians(TWIST), math.radians(TWIST)) * call("clamp", reach / NEAR, 0, 1))
    ry = let("ry", body_ry + (limited("tw", wanted, TURN_RATE, fresh) - body_ry) * k)
    turned_y = spin("ry", ry)

    # --- 3. the torso leans towards the holds by what the arms still lack once they have slid
    # out a little
    right, left = (-SIDE, DROP, 0.0), (SIDE, DROP, 0.0)  # the shoulders from the neck
    was, moved = _turned(right, game), _turned(right, (game[0], turned_y, STILL))
    ex, ey, ez = (let(f"e{axis}", grip_at[place] - (pivot["right"][place] + moved[place] - was[place])) for place, axis in enumerate("xyz"))
    lack = let("lack", call("sqrt", ex * ex + ey * ey + ez * ez) - HAND)
    was, moved = _turned(left, game), _turned(left, (game[0], turned_y, STILL))
    fx, fy, fz = (let(f"e2{axis}", other_at[place] - (pivot["left"][place] + moved[place] - was[place])) for place, axis in enumerate("xyz"))
    lack_other = let("lack2", call("sqrt", fx * fx + fy * fy + fz * fz) - HAND)
    pull_right, pull_left = shown["rh"], shown["lh"]  # how much each hold counts
    to_x, to_z = let("mx", ex * pull_right + fx * pull_left), let("mz", ez * pull_right + fz * pull_left)  # along the ground, from the shoulders to the holds
    lean = let("lean", call("clamp", (call("max", lack * pull_right, lack_other * pull_left) - EASY) / span, 0, most) / call("max", call("sqrt", to_x * to_x + to_z * to_z), 0.01))
    # a lean towards a point along the ground is a turn around x of the turned torso and one around z
    forward = let("lean_x", -lean * to_z / call("max", turned_y[1], 0.3))
    aside = let("lean_z", lean * to_x + forward * turned_y[0])
    rx = let("rx", body_rx + limited("lnx", forward, LEAN_RATE, fresh) * k)
    rz = let("rz", limited("lnz", aside, LEAN_RATE, fresh) * k)
    turned = (spin("rx", rx), turned_y, spin("rz", rz))
    # it turns and leans about its hips: they stay where the game put them, over the legs, and the neck moves
    hips_were, hips = _turned((0.0, HIPS, 0.0), game), _turned((0.0, HIPS, 0.0), turned)
    neck = [let(f"n{axis}", hips_were[place] - hips[place]) for place, axis in enumerate("xyz")]

    # --- 4. each arm from its shoulder, which moves with the torso from where the game put it:
    # towards its hold by its share of it, sliding for the last pixels
    def put(part: str, expression):
        lines.append((part, _expression(expression)))

    limbs = []
    for arm, sign, hold, holds in zip(ARMS, (-1.0, 1.0), (grip_at, other_at), (shown["rh"], shown["lh"])):
        c = arm[0]
        corner = (sign * SIDE, DROP, 0.0)
        was, now_at = _turned(corner, game), _turned(corner, turned)
        shoulder = [let(f"s{c}{axis}", pivot[arm][place] + neck[place] + now_at[place] - was[place]) for place, axis in enumerate("xyz")]
        to_hold = [let(f"d{c}{axis}", hold[place] - shoulder[place]) for place, axis in enumerate("xyz")]
        far = let(f"far{c}", call("max", call("sqrt", sum((part * part for part in to_hold), Number(0.0))), 0.01))
        share = let(f"k{c}", k * holds)
        slide = let(f"slide{c}", call("clamp", far - HAND, -SLIDE[0], SLIDE[1]) * share / far)
        # for what is still missing once it has slid out, the arm grows a little
        longer = let(f"long{c}", call("clamp", (far - HAND - SLIDE[1]) / HAND, 0, STRETCH) * share)
        point_x = let(f"{c}_rx", -call("acos", call("clamp", to_hold[1] / far, -1, 1)))
        # an arm that points nearly straight down or up has no side to turn to
        point_y = let(f"{c}_ry", call("atan2", -to_hold[0], -to_hold[2]) * call("clamp", call("sqrt", to_hold[0] * to_hold[0] + to_hold[2] * to_hold[2]) / 2, 0, 1))
        limbs.append((arm, shoulder, to_hold, slide, point_x, point_y, share, longer))

    # --- the parts
    put("root.ry", Name("root.ry") + call("torad", whole))
    put("body.rx", rx)
    put("body.ry", ry)
    put("body.rz", rz)
    for place, axis in enumerate("xyz"):
        put(f"body.t{axis}", Name(f"body.t{axis}") + neck[place])
        put(f"head.t{axis}", Name(f"head.t{axis}") + neck[place])
    for arm, shoulder, to_hold, slide, point_x, point_y, share, longer in limbs:
        part = f"{arm}_arm"
        for place, axis in enumerate("xyz"):
            put(f"{part}.t{axis}", shoulder[place] + to_hold[place] * slide)
        put(f"{part}.sy", Name(f"{part}.sy") + longer)
        with_torso = Name(f"{part}.ry") + ry - body_ry
        put(f"{part}.rx", Name(f"{part}.rx") + (point_x - Name(f"{part}.rx")) * share)
        put(f"{part}.ry", with_torso + (point_y - with_torso) * share)
        put(f"{part}.rz", Name(f"{part}.rz") * (1 - share))
    return lines


def player_model() -> dict[str, Any]:
    """The .jem of the player: the game's model with the animation on its root."""
    lines = program()
    if len({key for key, _ in lines}) != len(lines):
        raise ValueError("a value of a part is set twice: the lines of an animation are an object, a key has one value")
    return {
        "credit": "Landryl Weapons: the body during an attack (landryl/body.py)",
        "textureSize": [64, 64],
        "models": [{
            "part": "root", "id": "landryl_weapons_body", "invertAxis": "xy", "translate": [0, 0, 0], "attach": True,
            "animations": [{key: text(expression) for key, expression in lines}],
        }],
    }


def write_body(folder: Path):
    """Writes the player models into the resource pack."""
    model = json.dumps(player_model(), indent=1)
    for name in FILES:
        file = Path(folder) / f"assets/minecraft/emf/cem/{name}.jem"
        file.parent.mkdir(parents=True, exist_ok=True)
        file.write_text(model, encoding="utf-8")


# ------------------------------------------------------------------ the animation, run here
DRAWN = ("head", "body", "right_arm", "left_arm", "right_leg", "left_leg")  # the parts with a box
PARTS = ("root", *DRAWN)  # root: the whole model, which the others are parts of
# (pivot, corner of the box from the pivot, size of the box) of the game's model
BOXES = {
    "head": ((0.0, 0.0, 0.0), (-4.0, -8.0, -4.0), (8.0, 8.0, 8.0)),
    "body": ((0.0, 0.0, 0.0), (-4.0, 0.0, -2.0), (8.0, 12.0, 4.0)),
    "right_arm": ((-5.0, 2.0, 0.0), (-3.0, -2.0, -2.0), (4.0, 12.0, 4.0)),
    "left_arm": ((5.0, 2.0, 0.0), (-1.0, -2.0, -2.0), (4.0, 12.0, 4.0)),
    "right_leg": ((-1.9, 12.0, 0.0), (-2.0, 0.0, -2.0), (4.0, 12.0, 4.0)),
    "left_leg": ((1.9, 12.0, 0.0), (-2.0, 0.0, -2.0), (4.0, 12.0, 4.0)),
}


def standing(pitch: float = 0.0, yaw: float = 0.0, crouching: bool = False) -> dict[str, float]:
    """The values of the parts as the game leaves them for a player who stands still with an
    item in the right hand, the head turned `yaw` degrees to the right of the body and `pitch`
    down (HumanoidModel.setupAnim), but for the slow sway of the arms."""
    pose = {}
    for part in PARTS:
        for axis, at in zip("xyz", BOXES[part][0] if part in BOXES else (0.0, 0.0, 0.0)):
            pose[f"{part}.t{axis}"] = at
            pose[f"{part}.r{axis}"] = 0.0
    for arm in ARMS:
        pose[f"{arm}_arm.sy"] = 1.0  # the length of an arm, times its own
    pose["head.rx"], pose["head.ry"] = math.radians(pitch), math.radians(yaw)
    pose["right_arm.rx"] = -math.pi / 10  # the arm of a hand that holds an item is a little raised
    if crouching:
        pose["body.rx"] = 0.5
        pose["body.ty"] = 3.2
        pose["head.ty"] = 4.2
        for arm in ARMS:
            pose[f"{arm}_arm.rx"] += 0.4
            pose[f"{arm}_arm.ty"] = 5.2
        for leg in ("right_leg", "left_leg"):
            pose[f"{leg}.tz"] = 4.0
    return pose


class Body:
    """A player the animation runs on, frame after frame: the variables it keeps."""

    def __init__(self):
        self.lines = program()
        self.kept: dict[str, float] = {}
        read = set().union(*(names(expression) for _, expression in self.lines))
        self.truths = sorted(name for name, truth in read if truth and name in AWAY)
        self.variables = sorted(name for name, _ in read if name.startswith(VARIABLE))

    def frame(self, time: float, flags: list[bool], pitch: float = 0.0, yaw: float = 0.0, crouching: bool = False,
              parts: dict[str, float] | None = None, image: bool = False, **truths: bool) -> dict[str, float]:
        """One frame at `time` ticks, the held weapon with `flags` ([]: shown): the values of
        the parts once the animation ran. `parts`: values the game gave other than standing
        still; `image`: the model is the one of an image of a player (a mannequin), which has
        its weapon elsewhere in its NBT (HELD); `truths`: the ones of the mod that hold
        (is_in_gui=True)."""
        if set(truths) - set(self.truths):
            raise ValueError(f"the animation does not read {sorted(set(truths) - set(self.truths))}")
        numbers = {"time": time % WRAP, "head_pitch": pitch, "head_yaw": yaw, **standing(pitch, yaw, crouching), **(parts or {})}
        given: dict[str, float | bool] = {name: single(number) for name, number in numbers.items()}
        given.update({name: bool(truths.get(name, False)) for name in self.truths})
        given.update({name: self.kept.get(name, 0.0) for name in self.variables})
        for place in range(FLAG_NUMBER + NUMBER_BITS):
            for where in range(len(HELD)):
                given[Flag(place, where).name] = where == int(image) and place < len(flags) and flags[place]
        for key, expression in self.lines:
            given[key] = value(expression, given)
            if key.startswith(VARIABLE):
                self.kept[key] = given[key]
        return {key: number for key, number in given.items() if key.split(".")[0] in PARTS}


def _matrix(pose: dict[str, float], part: str) -> Matrix:
    turn = [math.degrees(pose[f"{part}.r{axis}"]) for axis in "xyz"]
    return _mul(_rotation("z", turn[2]), _mul(_rotation("y", turn[1]), _rotation("x", turn[0])))


def _at(pose: dict[str, float], part: str, point: Vector) -> Vector:
    """A point of a part (from its pivot) in model space: the part is turned and put in the
    model, and the model turned as a whole (`root`)."""
    turned = _apply(_matrix(pose, part), point)
    return _apply(_matrix(pose, "root"), (pose[f"{part}.tx"] + turned[0], pose[f"{part}.ty"] + turned[1], pose[f"{part}.tz"] + turned[2]))


def hand(pose: dict[str, float], arm: str = "right") -> Vector:
    """Where a hand is, in model space."""
    return _at(pose, f"{arm}_arm", (0.0, HAND * pose.get(f"{arm}_arm.sy", 1.0), 0.0))


def _placed(animation: Animation, tick: float, pitch: float, yaw: float, crouching: bool):
    """Weapon space (landryl/hold.py) → model space at a tick of the client, for a player who looks
    `pitch` degrees down and `yaw` to the right of the body: the display as the game shows it,
    turned by the view plus the aim. Worked out from the animation itself (Animation.state,
    Animation.aim), not from `channels`; not the glide of the first tick of an attack that
    follows another."""
    state = animation.state(tick)
    aim = animation.aim(min(max(tick - AIM_LAG, 0.0), animation.end))
    frame = _mul(_rotation("y", -(yaw + aim[0])), _rotation("x", pitch + aim[1]))
    eyes = EYES + (4.2 * EYES_CROUCH if crouching else 0.0)

    def place(point: Vector) -> Vector:
        held = _apply(state.rotation, point)
        seen = _apply(frame, tuple(held[axis] * state.scale + state.hand[axis] for axis in range(3)))
        return (seen[0] / PIXEL, eyes - seen[1] / PIXEL, -seen[2] / PIXEL)

    return place


def holds(name: str, tick: float, pitch: float = 0.0, yaw: float = 0.0, crouching: bool = False) -> dict[str, Vector | None]:
    """Where the display holds, at a tick of the client, the point of the weapon each hand has
    its place on in an animation of BODY_ANIMATIONS, in model space; None: that hand holds
    nothing."""
    animation, grasp = ANIMATIONS[name], BODY_ANIMATIONS[name]
    place = _placed(animation, tick, pitch, yaw, crouching)
    left = (0.0, 0.0, -_drawn(animation, grasp.string, tick)) if grasp.string else None if grasp.left is None else (0.0, _left_at(animation, grasp, tick), 0.0)
    return {"right": None if grasp.right is None else place((0.0, grasp.right, 0.0)), "left": None if left is None else place(left)}


# ------------------------------------------------------------------ preview
CELL = (190, 170, 130)  # width, height of the view from the front, height of the view from above
ZOOM = (2.6, 2.2)  # image pixels per model pixel, from the front and from above
FRAME_STEP = 0.5  # ticks between two frames of the run
PREVIEW_EVERY = 2  # ticks between two cells of a row (the last pose of an animation has one of its own)
FRONT = (152.0, 16.0)  # the view from the front: degrees round the player from behind, by their right; degrees above
LABEL = 12  # height of the line over a row
C_BACK = (26, 27, 33, 255)
C_TEXT = (214, 216, 224, 255)
C_FAINT = (86, 90, 104, 255)
C_OFF = (236, 96, 72, 255)
C_HANDS = {"right": (250, 226, 120, 255), "left": (150, 240, 190, 255)}
C_WEAPON = (236, 238, 244, 255)
C_PARTS = {
    "head": (150, 128, 108), "body": (72, 118, 150), "right_arm": (226, 176, 92), "left_arm": (112, 190, 150),
    "right_leg": (66, 72, 110), "left_leg": (76, 82, 122),
}
SHADES = (1.0, 0.82, 0.66)  # of a face that looks along y, x, z


def _faces(pose: dict[str, float]) -> list[tuple[list[Vector], tuple[int, int, int, int]]]:
    """The faces of the boxes of the model: corners in model space, colour."""
    faces = []
    for part in DRAWN:
        _, low, size = BOXES[part]
        high = tuple(a + b for a, b in zip(low, size))
        for axis in range(3):
            others = [other for other in range(3) if other != axis]
            for end in (low, high):
                corners = []
                for first, second in ((0, 0), (1, 0), (1, 1), (0, 1)):
                    point = [0.0, 0.0, 0.0]
                    point[axis] = end[axis]
                    point[others[0]] = (low, high)[first][others[0]]
                    point[others[1]] = (low, high)[second][others[1]]
                    point[1] *= pose.get(f"{part}.sy", 1.0)  # an arm that has grown
                    corners.append(_at(pose, part, tuple(point)))
                shade = SHADES[(1, 0, 2)[axis]]
                faces.append((corners, (*(round(channel * shade) for channel in C_PARTS[part]), 255)))
    return faces


def _cell(pose: dict[str, float], held: dict[str, Vector | None], ends: tuple[Vector, Vector], holding: dict[str, float], label: str) -> Image.Image:
    """One moment: the model from the front and from above, the weapon as a line from one of
    its `ends` to the other, the hold of each hand that holds (red dots), the two hands
    (yellow: the right one, green: the left one) and the pixels from each to its hold;
    `holding`: how much each hand holds (0: it has let go, or holds nothing)."""
    image = Image.new("RGBA", (CELL[0], CELL[1] + CELL[2]), C_BACK)
    draw = ImageDraw.Draw(image)
    round_about, above = math.radians(FRONT[0]), math.radians(FRONT[1])

    def front(point: Vector) -> tuple[float, float, float]:
        """Image x, y and how near the eye that looks at the player."""
        aside = point[0] * math.cos(round_about) + point[2] * math.sin(round_about)
        near = point[2] * math.cos(round_about) - point[0] * math.sin(round_about)
        down = point[1] - 9.0
        return (CELL[0] / 2 - aside * ZOOM[0], CELL[1] * 0.5 + (down * math.cos(above) + near * math.sin(above)) * ZOOM[0],
                near * math.cos(above) - down * math.sin(above))

    def top(point: Vector) -> tuple[float, float, float]:
        return (CELL[0] / 2 - point[0] * ZOOM[1], CELL[1] + CELL[2] * 0.72 + point[2] * ZOOM[1], -point[1])

    faces = _faces(pose)
    palms = {arm: hand(pose, arm) for arm in ARMS}
    for view, clip in ((front, (0, 0, CELL[0], CELL[1])), (top, (0, CELL[1], CELL[0], CELL[1] + CELL[2]))):
        layer = Image.new("RGBA", image.size, (0, 0, 0, 0))
        layer_draw = ImageDraw.Draw(layer)
        drawn = []
        for corners, colour in faces:
            seen = [view(corner) for corner in corners]
            drawn.append((sum(point[2] for point in seen) / 4, [(point[0], point[1]) for point in seen], colour))
        line = [view(end) for end in ends]
        drawn.append(((line[0][2] + line[1][2]) / 2, [(point[0], point[1]) for point in line], C_WEAPON))
        for _, points, colour in sorted(drawn, key=lambda entry: entry[0]):
            if len(points) == 4:
                layer_draw.polygon(points, fill=colour, outline=(*(round(channel * 0.6) for channel in colour[:3]), 255))
            else:
                layer_draw.line((*points[0], *points[1]), fill=colour, width=2)
        for point, colour in (*((view(hold), C_OFF) for hold in held.values() if hold is not None), *((view(palms[arm]), C_HANDS[arm]) for arm in ARMS)):
            layer_draw.ellipse((point[0] - 2, point[1] - 2, point[0] + 2, point[1] + 2), fill=colour)
        image.alpha_composite(layer.crop(clip), (clip[0], clip[1]))
    draw.line((0, CELL[1], CELL[0], CELL[1]), fill=C_FAINT)
    draw.text((3, 2), label, fill=C_TEXT)
    across = 3
    for arm in ARMS:
        free = held[arm] is None or holding[arm] < 0.5
        gap = 0.0 if held[arm] is None else math.dist(palms[arm], held[arm])
        said = f"{arm} {'free' if free else format(gap, '.1f')}"
        draw.text((across, CELL[1] + 2), said, fill=C_OFF if gap > 1.0 and not free else C_FAINT)
        across += 76
    return image


def body_preview(category: str, views: tuple[tuple[float, bool], ...] = ((0.0, False),)) -> Image.Image:
    """The body through each animation of BODY_ANIMATIONS of a weapon category, from rest, one
    row for each of `views` (degrees the player looks down, whether crouching). A cell every
    PREVIEW_EVERY ticks of the client: the model from the front and from above (the right arm
    yellow, the left one green), the weapon as a line, the hold of each hand that holds (red
    dots), the two hands (yellow and green dots), and the pixels from each hand to its hold
    ("free": the hand holds nothing, or has let go)."""
    hold = HOLD[category]
    rows = []
    for number, name in enumerate(BODY_ANIMATIONS, 1):
        if body_category(name) != category:
            continue
        animation = ANIMATIONS[name]
        ticks = [tick for tick in range(animation.end + 3) if tick % PREVIEW_EVERY == 0 or tick == animation.end]
        for pitch, crouching in views:
            body = Body()
            time = 100.0
            for _ in range(2):
                body.frame(time, [], pitch, 0.0, crouching)
                time += FRAME_STEP
            cells = []
            for tick in range(animation.end + 3):
                for _ in range(round(1 / FRAME_STEP) if tick else 1):
                    pose = body.frame(time, body_flags(number, 1), pitch, 0.0, crouching)
                    time += FRAME_STEP
                if tick not in ticks:
                    continue
                placed = _placed(animation, tick, pitch, 0.0, crouching)
                ends = (placed((0.0, -hold.length * hold.grip, 0.0)), placed((0.0, hold.length * (1 - hold.grip), 0.0)))
                holding = {"right": body.kept[VARIABLE + "kr"], "left": body.kept[VARIABLE + "kl"]}
                cells.append(_cell(pose, holds(name, tick, pitch, 0.0, crouching), ends, holding, str(tick)))
            stance = ("crouching, " if crouching else "") + ("looking level" if not pitch else f"looking {abs(pitch):g} degrees {'down' if pitch > 0 else 'up'}")
            rows.append((f"{name}: {stance}", cells))
    height = LABEL + CELL[1] + CELL[2]
    sheet = Image.new("RGBA", (CELL[0] * max(len(cells) for _, cells in rows), height * len(rows)), C_BACK)
    draw = ImageDraw.Draw(sheet)
    for row, (label, cells) in enumerate(rows):
        for column, cell in enumerate(cells):
            sheet.paste(cell, (column * CELL[0], row * height + LABEL))
            draw.line((column * CELL[0], row * height + LABEL, column * CELL[0], (row + 1) * height), fill=C_BACK)
        draw.text((3, row * height), label, fill=C_TEXT)
    return sheet
