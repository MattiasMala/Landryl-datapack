"""Attacks shown by an item display (weapons:move/*, docs/combat).

A move is what one attack does: an animation of the weapon, and the functions it runs at given
ticks (the hit, a projectile). The weapon is an item display that follows the player's eyes
(weapons:move/display/*); the weapon in the hand is hidden meanwhile (landryl/assets.py).

- `Pose`, `Animation`: where the display holds the weapon, tick by tick. The display turns with
  the player's view plus the `aim` of the pose (set every tick; the game smooths it over one
  tick), and its transformation places the weapon (the game interpolates between two poses).
- `ANIMATIONS`: every animation. `MOVES`: every move (weapons:move/run/<name>).
- `AREAS`: the hit areas (weapons:move/area/<name>).
- `IMPLEMENTED`: the skill tree nodes the moves read. Of the other nodes only the passives that
  are plain bonuses act (landryl/tree.py `in_game`).
- `preview`: a sheet with the frames of the animations of one weapon category.
"""

import math
from dataclasses import dataclass, replace
from typing import Any, NamedTuple

from nbtlib import Float, Int
from PIL import Image, ImageDraw

from .abilities import ULTIMATE_HOLD
from .hold import CUTOUT, HOLD, HoldModel, dot
from .item_icon import FACES, Matrix, ResourcePack, Vector, _apply, _default_uv, _element_transform, _mul, _resolve, _rotation

__all__ = [
    "Pose", "Animation", "Move", "Area", "ANIMATIONS", "MOVES", "AREAS", "IMPLEMENTED", "MOVE_OBJECTIVES",
    "LEAD_TICKS", "LINGER_TICKS", "DISPLAY_LIFE", "COMBO_IDLE_TICKS", "CHARGE_TICKS", "CHARGE_FACTOR",
    "SHIFT", "LEAVES", "TRAIL_START", "TRAIL_JOIN", "move_id", "event_function", "rays", "points", "trail", "preview",
    "GATHER_RAISE", "GATHER_STEP", "LOWER_TICKS", "lowered",
]

# The client sees the display late: one tick for the server to learn where the player is, one
# for the display to get there. It is placed where the player will be after LEAD_TICKS (to tune).
LEAD_TICKS = 2
LINGER_TICKS = 4  # after a move the display keeps its last pose this long: the next attack goes on from it
DISPLAY_LIFE = 3  # a display that nobody placed for this many ticks is removed (its player left)
COMBO_IDLE_TICKS = 60  # this long without attacking, and the count of attacks in a row starts again
# holding the attack with a charge node (Reckless Swing, Long Thrust, Full Draw, Charged Bolt):
# ticks to the full charge, and the damage of a full charge (thousandths)
CHARGE_TICKS = {"gravis": 40, "hasta": 30, "telum": 30, "focus": 40}
CHARGE_FACTOR = {"gravis": 2500, "hasta": 2000, "telum": 2000, "focus": 2500}
# The weapon while an ultimate is charged (Shift held, weapons:ability/charge/*; the moves
# <category>_ultimate, to tune): ticks for it to get from where it is left after an attack to
# the pose it is charged in, ticks between two of its poses from then on, and ticks for it to
# go back when Shift is let go too soon
GATHER_RAISE = 8
GATHER_STEP = 2
LOWER_TICKS = 3

# player scoreboards of the moves (weapons:move/*)
MOVE_OBJECTIVES = [
    "weapons.move",  # id of the move in progress (MOVES), 0 = none; on an image of a player: the move its body plays
    "weapons.move_t",  # its tick
    "weapons.busy",  # ticks before a new attack can start (events of the move still to come)
    "weapons.linger",  # ticks the display stays after the move
    "weapons.life",  # on the display: ticks before it is removed when nobody places it
    "weapons.px", "weapons.py", "weapons.pz",  # where the player's eyes were last tick (thousandths)
    "weapons.jumped",  # 1: a move teleported the player this tick (not a movement for the display)
    "weapons.held_for",  # ticks the attack button has been held
    "weapons.combo", "weapons.combo_idle",  # attacks in a row, ticks since the last one
    "weapons.streak", "weapons.streak_id", "weapons.eid",  # stabs in a row on one enemy, that enemy (its weapons.eid)
    "weapons.charge",  # ticks of charge; ticks of a dive or of a thrown weapon
    "weapons.m.factor", "weapons.m.level", "weapons.m.flag", "weapons.m.interval",  # values of the move in progress
    "weapons.guarding", "weapons.guard",  # Guard Stance: the guard is up, hits blocked
    "weapons.barrage",  # Arcane Barrage charges
    "weapons.mended",  # the last Mending Bolt that healed the player
    "weapons.body",  # 0 or 1, turned over at each start of a move that moves the body (landryl/body.py)
    "weapons.body_t",  # on an image of a player: ticks before the animation its body plays is over (weapons:moves image_plays)
    "weapons.image",  # on the weapon display of an image of a player: the number (weapons.t.a) of its image
]

# skill tree nodes the moves read (node keys of definitions/tree_<category>.bolt)
IMPLEMENTED = {
    "acies": ("twin_fangs", "coup_de_grace", "finishing_flourish", "slide_cut", "vanishing_strike", "long_shadow"),
    "gladius": ("third_stroke", "wide_arc", "crusader_strike", "guard_stance", "aerial_combo", "flowing_blade"),
    "gravis": ("reckless_swing", "backswing", "shoulder_check", "planted_feet", "ground_pound", "overhead_smash"),
    "hasta": ("long_thrust", "low_sweep", "scythe_arc", "harvest", "trident_throw", "three_prongs"),
    "telum": ("full_draw", "double_nock", "pack_volley", "whistling_arrow", "lob", "scattershot"),
    "focus": ("charged_bolt", "flame_fan", "arcane_barrage", "wand_beam", "halo", "mending_bolt"),
}


# ------------------------------------------------------------------ poses and animations
@dataclass(frozen=True)
class Pose:
    """Where the display holds the weapon, in its own frame (blocks; x left, y up, z ahead; the
    origin at the player's eyes; the frame is the player's view turned by `aim`).
    hand: where the grip is.
    tilt: degrees the weapon leans ahead from upright (90 points ahead, 180 down).
    turn: then to the right, around the vertical.
    roll: before both, around its own axis (90: the leading side to the right, -90: to the left).
    lean: after all, around the view line (the tip to the right).
    aim: yaw (to the right) and pitch (down) added to the player's view.
    stage: how far a bow is drawn (0-3, landryl/hold.py PULL_STAGES)."""

    hand: Vector
    tilt: float = 0
    turn: float = 0
    roll: float = 0
    lean: float = 0
    aim: tuple[float, float] = (0, 0)
    scale: float = 1
    stage: int = 0

    @property
    def rotation(self) -> Matrix:
        turned = _mul(_rotation("y", -self.turn), _mul(_rotation("x", self.tilt), _rotation("y", -self.roll)))
        return _mul(_rotation("z", self.lean), turned)

    @property
    def mirrored(self) -> "Pose":
        """The same pose on the other side of the player."""
        return replace(self, hand=(-self.hand[0], self.hand[1], self.hand[2]), turn=-self.turn, roll=-self.roll,
                       lean=-self.lean, aim=(-self.aim[0], self.aim[1]))


def _quaternion(m: Matrix) -> tuple[float, float, float, float]:
    """x, y, z, w of a rotation matrix."""
    trace = m[0][0] + m[1][1] + m[2][2]
    if trace > 0:
        s = math.sqrt(trace + 1) * 2
        return ((m[2][1] - m[1][2]) / s, (m[0][2] - m[2][0]) / s, (m[1][0] - m[0][1]) / s, s / 4)
    i = max(range(3), key=lambda axis: m[axis][axis])
    j, k = (i + 1) % 3, (i + 2) % 3
    s = math.sqrt(1 + m[i][i] - m[j][j] - m[k][k]) * 2
    q = [0.0, 0.0, 0.0, (m[k][j] - m[j][k]) / s]
    q[i] = s / 4
    q[j] = (m[j][i] + m[i][j]) / s
    q[k] = (m[k][i] + m[i][k]) / s
    return (q[0], q[1], q[2], q[3])


def _matrix(q: tuple[float, float, float, float]) -> Matrix:
    x, y, z, w = q
    return [
        [1 - 2 * (y * y + z * z), 2 * (x * y - z * w), 2 * (x * z + y * w)],
        [2 * (x * y + z * w), 1 - 2 * (x * x + z * z), 2 * (y * z - x * w)],
        [2 * (x * z - y * w), 2 * (y * z + x * w), 1 - 2 * (x * x + y * y)],
    ]


def _slerp(a: tuple[float, ...], b: tuple[float, ...], share: float) -> tuple[float, float, float, float]:
    """Between two rotations by the shortest way, as the game interpolates a transformation."""
    cos = sum(x * y for x, y in zip(a, b))
    if cos < 0:
        b, cos = tuple(-v for v in b), -cos
    if cos > 0.9995:
        q = [x + (y - x) * share for x, y in zip(a, b)]
    else:
        angle = math.acos(cos)
        q = [(math.sin((1 - share) * angle) * x + math.sin(share * angle) * y) / math.sin(angle) for x, y in zip(a, b)]
    size = math.sqrt(sum(v * v for v in q))
    return (q[0] / size, q[1] / size, q[2] / size, q[3] / size)


def _floats(values) -> list[Float]:
    return [Float(round(value, 4)) for value in values]


def _transformation(pose: Pose) -> dict[str, Any]:
    return {
        "translation": _floats(pose.hand),
        "left_rotation": _floats(_quaternion(pose.rotation)),
        "scale": _floats([pose.scale] * 3),
        "right_rotation": _floats([0, 0, 0, 1]),
    }


class Step(NamedTuple):
    """At `tick` of the move the display starts to move to a pose: the data to merge into it."""

    tick: int
    nbt: dict[str, Any]


class Aim(NamedTuple):
    """From tick `first` to `last` the display is turned by yaw and pitch from the player's view."""

    first: int
    last: int
    yaw: float
    pitch: float


class State(NamedTuple):
    """The display at one moment (for the previews)."""

    hand: Vector
    rotation: Matrix
    scale: float
    aim: tuple[float, float]
    stage: int


@dataclass(frozen=True)
class Animation:
    """Poses at given ticks, the first at tick 0. The display takes the first pose at once and
    moves from each pose to the next; a move that holds stays on the last one."""

    keys: tuple[tuple[int, Pose], ...]

    def __post_init__(self):
        ticks = [tick for tick, _ in self.keys]
        if ticks[0] != 0 or any(a >= b for a, b in zip(ticks, ticks[1:])):
            raise ValueError(f"the ticks of an animation start at 0 and grow: {ticks}")
        starts = [step.tick for step in self.steps()]
        if len(set(starts)) != len(starts):
            raise ValueError(f"two poses of an animation start at the same tick: {ticks}")

    @property
    def end(self) -> int:
        return self.keys[-1][0]

    @property
    def mirrored(self) -> "Animation":
        return Animation(tuple((tick, pose.mirrored) for tick, pose in self.keys))

    def shifted(self, by: Vector) -> "Animation":
        """The same animation with the weapon moved (blocks to the left, up, ahead)."""
        return Animation(tuple((tick, replace(pose, hand=tuple(a + b for a, b in zip(pose.hand, by)))) for tick, pose in self.keys))

    def _legs(self) -> list[tuple[int, int, Pose, Pose]]:
        """Start tick, duration, pose left and pose reached of each move between two poses. The
        first pose is set at tick 0, so the first leg starts at tick 1."""
        legs = []
        for (before_tick, before), (tick, pose) in zip(self.keys, self.keys[1:]):
            start = max(before_tick, 1)
            legs.append((start, max(1, tick - start), before, pose))
        return legs

    def steps(self) -> list[Step]:
        def merge(pose: Pose, duration: int) -> dict[str, Any]:
            return {"transformation": _transformation(pose), "interpolation_duration": Int(duration), "start_interpolation": Int(0)}

        steps = [Step(0, merge(self.keys[0][1], 1))]
        for start, duration, before, pose in self._legs():
            if _transformation(pose) != _transformation(before):
                steps.append(Step(start, merge(pose, duration)))
        return steps

    def aim(self, tick: float) -> tuple[float, float]:
        for (before_tick, before), (after_tick, after) in zip(self.keys, self.keys[1:]):
            if tick <= after_tick:
                share = (tick - before_tick) / (after_tick - before_tick)
                return (before.aim[0] + (after.aim[0] - before.aim[0]) * share, before.aim[1] + (after.aim[1] - before.aim[1]) * share)
        return self.keys[-1][1].aim

    def aims(self) -> list[Aim]:
        """The ticks at which the display is turned from the player's view (not turned: no entry)."""
        spans: list[Aim] = []
        for tick in range(self.end + 1):
            yaw, pitch = (round(value, 1) for value in self.aim(tick))
            if (yaw % 360, pitch) == (0, 0):
                continue
            if spans and spans[-1].last == tick - 1 and (spans[-1].yaw, spans[-1].pitch) == (yaw, pitch):
                spans[-1] = spans[-1]._replace(last=tick)
            else:
                spans.append(Aim(tick, tick, yaw, pitch))
        return spans

    def stages(self) -> list[tuple[int, int]]:
        """Tick → stage of the draw to show from then on; nothing for a weapon that is never drawn."""
        if not any(pose.stage for _, pose in self.keys):
            return []
        changes = [(0, self.keys[0][1].stage)]
        for tick, pose in self.keys[1:]:
            if pose.stage != changes[-1][1]:
                changes.append((tick, pose.stage))
        return changes

    def state(self, tick: float) -> State:
        """The display at a tick, interpolated as the game does."""
        pose = self.keys[0][1]
        hand, turn, size = pose.hand, _quaternion(pose.rotation), pose.scale
        for start, duration, before, after in self._legs():
            if tick <= start:
                break
            share = min(1.0, (tick - start) / duration)
            hand = tuple(a + (b - a) * share for a, b in zip(before.hand, after.hand))
            turn = _slerp(_quaternion(before.rotation), _quaternion(after.rotation), share)
            size = before.scale + (after.scale - before.scale) * share
        stage = [value for at, value in self.stages() if at <= tick][-1] if self.stages() else 0
        return State(hand, _matrix(turn), size, self.aim(min(tick, self.end)), stage)


def _animation(*keys: tuple[int, Pose]) -> Animation:
    return Animation(tuple(keys))


def _gathering(rest: Pose, held: Pose, rise: float = 0.05, shake: float = 0.0, twirl: float = 0.0, stir: float = 0.0) -> Animation:
    """The weapon while an ultimate is charged (Shift held for ULTIMATE_HOLD ticks): from the
    pose it is left in after an attack up to `held` in GATHER_RAISE ticks; then, until the
    ultimate is cast, it goes `rise` blocks higher little by little, and
      shake  trembles more and more: up to this many degrees to each side;
      twirl  turns about its own axis, this many degrees from a pose to the next;
      stir   its grip goes round a circle this many blocks across half of it."""
    keys = [(0, rest), (GATHER_RAISE, held)]
    ticks = range(GATHER_RAISE + GATHER_STEP, ULTIMATE_HOLD + GATHER_STEP + 1, GATHER_STEP)
    for place, tick in enumerate(ticks, 1):
        share = place / len(ticks)
        round_about = math.radians(90 * place)
        hand = (held.hand[0] + stir * math.sin(round_about), held.hand[1] + rise * share, held.hand[2] + stir * (math.cos(round_about) - 1))
        side = 1 if place % 2 else -1
        keys.append((tick, replace(held, hand=hand, lean=held.lean + side * shake * share, roll=held.roll + twirl * place)))
    return Animation(tuple(keys))


def _reach(category: str) -> float:
    """Blocks from the grip to the tip of a weapon of the category."""
    return HOLD[category].length * (1 - HOLD[category].grip)


def _aimed(hand: Vector, target: Vector, reach: float, flat: str = "eyes", **more: Any) -> Pose:
    """The weapon held at `hand` and pointing at `target`, turned around its own axis until its
    flat side faces the eyes as much as it can (a flat weapon seen from its edge is a line) or,
    with flat="up", faces up. Of the two ways, the one with the leading side lower."""
    way = tuple(b - a for a, b in zip(hand, target))
    size = math.sqrt(dot(way, way))
    way = tuple(value / size for value in way)
    tilt = math.degrees(math.acos(max(-1.0, min(1.0, way[1]))))
    turn = math.degrees(math.atan2(-way[0], way[2]))
    plain = Pose(hand, tilt=tilt, turn=turn).rotation
    side = (plain[0][0], plain[1][0], plain[2][0])  # where the flat side looks before the roll
    edge = (plain[0][2], plain[1][2], plain[2][2])  # where the leading side looks
    # rolled by r the flat side looks along  cos r · side + sin r · edge
    faced = (0.0, 1.0, 0.0) if flat == "up" else tuple(h + w * reach / 2 for h, w in zip(hand, way))
    roll = math.atan2(dot(edge, faced), dot(side, faced))
    if -math.sin(roll) * side[1] + math.cos(roll) * edge[1] > 0:
        roll += math.pi  # the leading side would look up
    return Pose(hand, tilt=round(tilt, 1), turn=round(turn, 1), roll=round((math.degrees(roll) + 180) % 360 - 180, 1), **more)


# the pose a weapon is left in after an attack: by the side, pointing up and ahead, as a held item
READY = {
    "acies": _aimed((-0.55, -0.46, 0.75), (-0.36, 0.10, 1.20), _reach("acies")),
    "gladius": _aimed((-0.60, -0.50, 0.80), (-0.40, 0.30, 1.40), _reach("gladius")),
    "gravis": _aimed((-0.55, -0.55, 0.78), (-0.30, 0.38, 1.36), _reach("gravis")),
    "hasta": _aimed((-0.55, -0.52, 0.60), (-0.30, 0.25, 1.60), _reach("hasta")),
    "focus": _aimed((-0.60, -0.46, 0.80), (-0.50, 0.50, 0.98), _reach("focus")),
}
# every pose of a category moved as a whole (blocks to the left, up, ahead): to tune
SHIFT = {"acies": (0.0, -0.10, 0.0)}


def _animations() -> dict[str, Animation]:
    found: dict[str, Animation] = {}

    # --- Acies: stabs at the crosshair from the lower right; the other hand mirrors them
    reach = _reach("acies")
    rest = READY["acies"]
    mark = (0.10, 0.0, 1.6)
    back = _aimed((-0.50, -0.42, 0.50), mark, reach)
    out = _aimed((-0.26, -0.30, 0.95), mark, reach)
    found["acies_stab"] = _animation((0, back), (2, out), (4, rest))
    found["acies_stab_left"] = found["acies_stab"].mirrored
    found["acies_twin"] = _animation(
        (0, back), (2, out), (3, _aimed((-0.34, -0.38, 0.66), mark, reach)), (4, _aimed((-0.12, -0.34, 0.98), (0.02, 0.02, 1.7), reach)), (6, rest))
    # Coup de Grace: the point turned down, raised, then driven in
    driven = _aimed((-0.14, -0.26, 0.98), (-0.02, -0.90, 1.22), reach)
    found["acies_coup"] = _animation(
        (0, _aimed((-0.34, 0.06, 0.62), (-0.18, -0.50, 0.95), reach)), (3, _aimed((-0.34, 0.14, 0.56), (-0.20, -0.45, 0.92), reach)),
        (5, driven), (8, driven), (10, rest))
    # Finishing Flourish: a flat slash from right to left
    slash = Pose((-0.10, -0.36, 0.70), tilt=56, turn=18, roll=-90, aim=(55, -4))
    found["acies_flourish"] = _animation((0, slash), (4, replace(slash, tilt=62, turn=-14, aim=(-55, 6))), (6, rest))
    # Slide Cut: the blade held out to the right
    found["acies_slide"] = _animation(
        (0, _aimed((-0.30, -0.32, 0.62), (-1.20, -0.22, 0.95), reach)), (3, _aimed((-0.30, -0.32, 0.70), (-1.20, -0.26, 0.80), reach)), (6, rest))
    # Abilities (weapons:ability/acies). Puncture: drawn far back, then driven in to the hilt
    lunged = _aimed((-0.20, -0.26, 1.15), (0.06, 0.0, 1.9), reach, scale=1.1)
    found["acies_puncture"] = _animation((0, back), (2, _aimed((-0.54, -0.40, 0.30), mark, reach)), (3, lunged), (5, lunged), (7, rest))
    # Whirling Blades: slashes from side to side while dashing
    found["acies_whirl"] = _animation((0, slash), (3, replace(slash, tilt=62, turn=-14, aim=(-55, 6))), (6, slash), (8, rest))
    # Blade Flurry: stabs as quick as they can be
    found["acies_flurry"] = _animation((0, back), (2, out), (3, back))
    found["acies_flurry_left"] = found["acies_flurry"].mirrored
    # Riposte: the blade across the view, its flat to the enemy
    found["acies_parry"] = _animation((0, rest), (2, Pose((-0.20, -0.34, 0.60), tilt=10, roll=90, lean=-50)))
    # the blade raised, point up: an ability that does not strike
    raised = _aimed((-0.40, -0.22, 0.70), (-0.34, 0.60, 0.82), reach)
    found["acies_cast"] = _animation((0, rest), (2, raised), (4, raised), (6, rest))
    # the charge of the ultimate: the blade raised before the face, turning in the hand
    found["acies_ultimate"] = _gathering(rest, _aimed((-0.24, -0.28, 0.62), (-0.18, 0.55, 0.70), reach), twirl=60)

    # --- Gladius: sweeps, the blade flat, pointing ahead and going a little down across the view
    reach = _reach("gladius")
    rest = READY["gladius"]
    sweep = Pose((-0.08, -0.42, 0.70), tilt=68, turn=20, roll=-90, aim=(58, 0))
    swept = replace(sweep, tilt=74, turn=-15, aim=(-58, 14))

    def from_left(animation: Animation) -> Animation:
        """The same sweep from the other side. The sword does not change hands: it is left by the right side all the same."""
        return Animation((*animation.mirrored.keys[:-1], animation.keys[-1]))

    found["gladius_sweep"] = _animation((0, sweep), (4, swept), (7, rest))
    found["gladius_sweep_left"] = from_left(found["gladius_sweep"])
    found["gladius_wide"] = _animation((0, replace(sweep, aim=(85, -6))), (4, replace(swept, aim=(-85, 10))), (7, rest))
    found["gladius_wide_left"] = from_left(found["gladius_wide"])
    mark = (0.25, 0.10, 2.0)
    found["gladius_thrust"] = _animation(
        (0, _aimed((-0.50, -0.42, 0.40), mark, reach)), (3, _aimed((-0.24, -0.32, 1.00), mark, reach)),
        (5, _aimed((-0.36, -0.38, 0.75), mark, reach)), (7, rest))
    # Crusader Strike: from above
    raised = Pose((-0.22, -0.16, 0.72), tilt=66, turn=-14, roll=-30, aim=(0, -72))
    struck = replace(raised, hand=(-0.20, -0.24, 0.74), tilt=80, aim=(0, 12))
    found["gladius_blow"] = _animation((0, raised), (4, struck), (6, struck), (8, rest))
    level = Pose((-0.08, -0.42, 0.70), tilt=68, roll=-90, aim=(120, 6))
    found["gladius_spin"] = _animation((0, level), (6, replace(level, aim=(-240, 4))), (8, replace(rest, aim=(-360, 0))))
    found["gladius_land"] = _animation((0, level), (4, replace(level, aim=(-240, 4))), (6, replace(rest, aim=(-360, 0))))
    # Guard Stance: the blade across the view, its flat to the enemy
    found["gladius_guard"] = _animation((0, rest), (2, Pose((-0.24, -0.40, 0.62), tilt=12, roll=90, lean=-42)))
    # Aerial Combo: the point down while falling
    found["gladius_dive"] = _animation(
        (0, _aimed((-0.18, 0.02, 0.60), (-0.08, -0.90, 0.84), reach)), (2, _aimed((-0.18, -0.02, 0.62), (-0.06, -1.00, 0.80), reach, aim=(0, 10))))
    # Abilities (weapons:ability/gladius). The blade raised, point up: one that does not cut
    lifted = _aimed((-0.42, -0.24, 0.72), (-0.36, 0.70, 0.86), reach)
    found["gladius_cast"] = _animation((0, rest), (2, lifted), (5, lifted), (8, rest))
    # Dash Strike: the blade held back through the dash, then the sweep
    found["gladius_dash"] = _animation((0, sweep), (7, sweep), (10, swept), (13, rest))
    # Rising Cut: from below to above
    found["gladius_rising"] = _animation((0, struck), (3, raised), (5, raised), (8, rest))
    # the charge of the ultimate: the sword raised before the body, as in a salute, its point a
    # little ahead: the whole blade is in the view
    found["gladius_ultimate"] = _gathering(rest, _aimed((-0.22, -0.42, 0.64), (-0.14, 0.70, 1.20), reach), shake=3)

    # --- Gravis: heavy swings, from the right shoulder down to the left
    reach = _reach("gravis")
    rest = READY["gravis"]
    high = Pose((-0.05, -0.40, 0.78), tilt=64, turn=24, roll=-90, aim=(52, -22))
    low = replace(high, tilt=72, turn=-18, aim=(-52, 30))
    found["gravis_swing"] = _animation((0, high), (1, high), (5, low), (7, replace(low, aim=(-60, 34))), (11, rest))
    # Backswing: the way back, the other edge leading
    flipped = replace(low, roll=90, aim=(-50, 14))
    returned = replace(flipped, turn=20, aim=(52, -6))
    found["gravis_swing_back"] = _animation((0, high), (1, high), (5, low), (6, flipped), (10, returned), (14, rest))
    # Reckless Swing: wound up over the right shoulder
    found["gravis_charge"] = _animation((0, rest), (4, _aimed((-0.36, -0.08, 0.58), (-0.75, 0.85, 0.25), reach)))
    # Shoulder Check: the weapon held across the body and shoved ahead
    shoved = _aimed((-0.44, -0.42, 0.85), (0.70, -0.10, 1.10), reach)
    found["gravis_shoulder"] = _animation((0, _aimed((-0.48, -0.44, 0.50), (0.70, -0.12, 0.80), reach)), (2, shoved), (4, shoved), (7, rest))
    level = Pose((-0.05, -0.40, 0.78), tilt=66, roll=-90, aim=(120, 8))
    found["gravis_spin"] = _animation((0, level), (1, level), (9, replace(level, aim=(-240, 6))), (12, replace(rest, aim=(-360, 0))))
    # Ground Pound and Overhead Smash: over the head, then down
    raised = Pose((-0.18, -0.12, 0.76), tilt=60, turn=-12, roll=-30, aim=(0, -78))
    slammed = replace(raised, hand=(-0.16, -0.26, 0.80), tilt=84, aim=(0, 20))
    found["gravis_pound"] = _animation((0, raised), (1, raised), (4, slammed), (8, slammed), (10, rest))
    found["gravis_pound_back"] = _animation((0, raised), (1, raised), (4, slammed), (5, slammed), (7, flipped), (11, returned), (15, rest))
    lifted = replace(raised, aim=(0, -82))
    smashed = replace(slammed, hand=(-0.16, -0.26, 0.95), aim=(0, 14), scale=1.1)
    found["gravis_smash"] = _animation((0, lifted), (1, lifted), (4, smashed), (8, smashed), (10, rest))
    found["gravis_smash_back"] = _animation((0, lifted), (1, lifted), (4, smashed), (5, smashed), (7, flipped), (11, returned), (15, rest))
    # Abilities (weapons:ability/gravis). Raised over the head: a roar, a leap, then the slam
    found["gravis_cast"] = _animation((0, rest), (2, lifted), (6, lifted), (9, rest))
    found["gravis_leap"] = _animation((0, rest), (3, raised))
    found["gravis_slam"] = _animation((0, raised), (2, slammed), (6, slammed), (9, rest))
    # Bull Rush: held across the body, ahead, through the charge
    found["gravis_rush"] = _animation((0, shoved), (9, shoved), (12, rest))
    # Brace: across the view, its flat to the enemy
    found["gravis_brace"] = _animation((0, rest), (2, Pose((-0.22, -0.40, 0.66), tilt=14, roll=90, lean=-46)))
    # the charge of the ultimate: the weapon held up before the body, heavy in the hands, its
    # head at the top of the view (at rest it is two thirds of the way up)
    found["gravis_ultimate"] = _gathering(rest, _aimed((-0.24, -0.44, 0.70), (-0.18, 0.85, 1.465), reach), shake=4)

    # --- Hasta: thrusts at the crosshair, from the hip or over the shoulder
    reach = _reach("hasta")
    rest = READY["hasta"]
    mark = (0.30, 0.08, 2.6)
    hip = _aimed((-0.50, -0.45, 0.10), mark, reach)
    out = _aimed((-0.30, -0.36, 1.00), mark, reach)
    home = _aimed((-0.46, -0.44, 0.40), mark, reach)
    found["hasta_thrust"] = _animation((0, hip), (3, out), (6, home), (8, rest))
    found["hasta_thrust_high"] = _animation(
        (0, _aimed((-0.45, 0.04, 0.05), (0.25, -0.20, 2.6), reach)), (3, _aimed((-0.28, -0.04, 0.95), (0.25, -0.20, 2.6), reach)), (6, home), (8, rest))
    # Long Thrust: drawn far back, then out to the full length of the arm
    drawn = _aimed((-0.55, -0.40, -0.35), mark, reach)
    found["hasta_charge"] = _animation((0, rest), (4, drawn))
    found["hasta_long"] = _animation((0, drawn), (2, _aimed((-0.25, -0.32, 1.50), (0.30, 0.08, 3.2), reach)), (6, home), (9, rest))
    sweep = Pose((-0.05, -0.50, 0.50), tilt=70, turn=20, roll=-90, aim=(65, 26))
    found["hasta_low"] = _animation((0, sweep), (4, replace(sweep, turn=-16, aim=(-65, 26))), (7, rest))
    sweep = Pose((-0.05, -0.42, 0.55), tilt=62, turn=22, roll=-90, aim=(85, 0))
    found["hasta_arc"] = _animation((0, sweep), (4, replace(sweep, tilt=66, turn=-18, aim=(-85, 12))), (7, rest))
    found["hasta_arc_left"] = found["hasta_arc"].mirrored
    # Three Prongs: the head laid flat, so the prongs are side by side
    found["hasta_prongs"] = _animation(
        (0, _aimed((-0.50, -0.45, 0.10), mark, reach, flat="up")), (3, _aimed((-0.30, -0.36, 1.00), mark, reach, flat="up", scale=1.15)),
        (6, _aimed((-0.46, -0.44, 0.40), mark, reach, flat="up")), (8, rest))
    # Trident Throw: back over the shoulder, then let go. In flight the display follows the
    # projectile, beside and below its path: seen from behind, a weapon on the path itself is a dot
    found["hasta_throw"] = _animation(
        (0, _aimed((-0.45, 0.10, -0.20), (0.10, 0.0, 2.5), reach)), (2, _aimed((-0.35, 0.12, 0.70), (0.10, 0.0, 2.5), reach)))
    flying = Pose((-0.30, -0.25, 0.0), tilt=90)
    found["hasta_flight"] = _animation((0, flying), (2, flying))
    found["hasta_catch"] = _animation((0, _aimed((-0.40, -0.10, 0.85), (0.0, 0.20, 2.2), reach)), (3, rest))
    # Abilities (weapons:ability/hasta). The spear upright: one that does not thrust
    upright = _aimed((-0.42, -0.34, 0.70), (-0.36, 0.80, 0.80), reach)
    found["hasta_cast"] = _animation((0, rest), (2, upright), (5, upright), (8, rest))
    # Spearfield: the point driven into the ground
    planted = _aimed((-0.30, 0.10, 0.70), (-0.22, -0.90, 0.95), reach)
    found["hasta_plant"] = _animation((0, rest), (3, planted), (6, planted), (9, rest))
    # Riptide: the spear ahead through the flight
    found["hasta_rip"] = _animation((0, out), (8, out), (11, rest))
    # the charge of the ultimate: the spear raised before the body, its point up and ahead
    found["hasta_ultimate"] = _gathering(rest, _aimed((-0.36, -0.40, 0.74), (-0.30, 0.80, 1.64), reach), shake=2.5)

    # --- Telum: the bow where and how the game holds it in first person, so the display takes
    # the place of the bow in the hand: on the right, its flat side to the left, leaning back,
    # two thirds of its size (tools/first_person.py works these numbers out from the model of a
    # weapon). The arrow leaves on the first tick, then the bow is drawn again
    drawn = Pose((-0.631, -0.271, 0.784), tilt=-20, scale=0.668, stage=3)
    loosed = replace(drawn, hand=(-0.631, -0.271, 0.834), stage=0)
    found["telum_shot"] = _animation((0, loosed), (3, replace(drawn, stage=1)), (5, replace(drawn, stage=2)), (6, drawn))
    found["telum_charge"] = _animation((0, replace(drawn, stage=1)), (3, replace(drawn, stage=2)), (6, replace(drawn, hand=(-0.631, -0.271, 0.744))))
    found["telum_lob"] = _animation(
        (0, replace(loosed, aim=(0, -35))), (3, replace(drawn, stage=1, aim=(0, -20))), (5, replace(drawn, stage=2, aim=(0, -8))), (6, drawn))
    # Abilities (weapons:ability/telum). Barrage: loosed and half drawn again, arrow after arrow
    half = replace(drawn, stage=2)
    found["telum_barrage"] = _animation((0, loosed), (2, half), (4, loosed), (6, half), (8, loosed), (10, half), (12, drawn))
    # Gestures of the abilities that shoot nothing: the bow stays undrawn (stage 0) and comes
    # back to where it sits in the hand. Sniper's Mark: the bow held out at arm's length,
    # pointing at the target, a short hold
    pointed = replace(loosed, hand=(-0.45, -0.25, 0.95), tilt=18)
    found["telum_point"] = _animation((0, loosed), (2, pointed), (5, pointed), (7, loosed))
    # Call Wolf: a call: the bow raised high, then brought down
    called = replace(loosed, hand=(-0.45, 0.30, 0.70), tilt=-35)
    found["telum_call"] = _animation((0, loosed), (3, called), (5, called), (8, loosed))
    # Hawk Strike and Kill Command: the bow swung up and back, then a sharp cut down and
    # forward at the target
    wound = replace(loosed, hand=(-0.55, 0.10, 0.55), tilt=-55)
    cut = replace(loosed, hand=(-0.40, -0.38, 1.00), tilt=35)
    found["telum_cut"] = _animation((0, loosed), (2, wound), (4, cut), (5, cut), (7, loosed))
    # Ballista: the bow brought down in front, as when setting something on the ground
    planted = replace(loosed, hand=(-0.30, -0.52, 0.90), tilt=10, aim=(0, 16))
    found["telum_plant"] = _animation((0, loosed), (3, planted), (5, planted), (7, loosed))
    # the charge of the ultimate: the bow raised a little and drawn slowly, then pulled past the full draw, trembling
    pulled = replace(drawn, hand=(-0.631, -0.271, 0.744), aim=(0, -10))
    found["telum_ultimate"] = _animation(
        (0, loosed), (5, replace(drawn, stage=1, aim=(0, -4))), (10, replace(drawn, stage=2, aim=(0, -8))), (15, replace(drawn, aim=(0, -10))),
        (17, replace(pulled, lean=2)), (19, replace(pulled, lean=-2)), (21, replace(pulled, lean=3)), (23, replace(pulled, lean=-3)))

    # --- Focus: the head of the staff jabs at the crosshair, then comes back
    reach = _reach("focus")
    rest = READY["focus"]
    mark = (0.15, 0.15, 1.8)
    cast = _aimed((-0.38, -0.36, 0.85), mark, reach)
    back = _aimed((-0.50, -0.42, 0.62), (0.0, 0.45, 1.6), reach)
    found["focus_bolt"] = _animation((0, cast), (2, back), (5, rest))
    found["focus_fan"] = _animation((0, replace(cast, aim=(30, 0))), (3, replace(cast, aim=(-30, 0))), (6, rest))
    raised = _aimed((-0.36, -0.30, 0.75), (-0.30, 0.80, 0.86), reach)
    found["focus_charge"] = _animation((0, rest), (4, raised))
    found["focus_release"] = _animation((0, raised), (2, replace(cast, scale=1.15)), (4, back), (7, rest))
    found["focus_beam"] = _animation((0, cast), (2, _aimed((-0.39, -0.37, 0.80), mark, reach)), (4, cast))
    found["focus_barrage"] = _animation(
        (0, cast), (2, _aimed((-0.44, -0.40, 0.70), mark, reach)), (4, _aimed((-0.34, -0.33, 0.88), mark, reach)), (6, back), (8, rest))
    # Abilities (weapons:ability/focus). The staff raised: a spell that is called down
    found["focus_cast"] = _animation((0, rest), (2, raised), (5, raised), (8, rest))
    # held out ahead while a spell pours from it
    found["focus_pour"] = _animation((0, rest), (2, cast))
    # the charge of the ultimate: the staff raised before the body, its head at the top of the
    # view, going round as if stirring the air
    found["focus_ultimate"] = _gathering(rest, _aimed((-0.30, -0.30, 0.74), (-0.225, 1.05, 1.385), reach), rise=0.08, stir=0.04)
    for name, animation in found.items():
        shift = SHIFT.get(name.partition("_")[0])
        if shift:
            found[name] = animation.shifted(shift)
    return found


ANIMATIONS = _animations()


# ------------------------------------------------------------------ moves
class Move(NamedTuple):
    """One attack: weapons:move/run/<name> plays the animation and runs the functions of
    `events` at their ticks (None: every tick): weapons:move/<function>, or the function named
    in full (an ability: weapons:ability/...). hold: the move stays on its last pose until one
    of its functions ends it or starts another move. area: the area of its hit when no node
    changes it (drawn in the previews)."""

    name: str
    category: str
    events: tuple[tuple[int | None, str], ...] = ()
    area: str | None = None
    hold: bool = False
    animation: str | None = None  # default: the animation of the same name

    @property
    def frames(self) -> Animation:
        return ANIMATIONS[self.animation or self.name]

    @property
    def busy(self) -> int:
        """Ticks from the start during which no other attack can start: until its last event."""
        return 1 + max((tick for tick, _ in self.events if tick is not None), default=-1)


MOVES = [
    Move("acies_stab", "acies", ((2, "acies/stab"),), "single_3"),
    Move("acies_stab_left", "acies", ((2, "acies/stab"),), "single_3"),
    Move("acies_twin", "acies", ((2, "acies/stab"), (4, "acies/stab")), "single_3"),
    Move("acies_coup", "acies", ((5, "acies/coup"),), "single_3"),
    Move("acies_flourish", "acies", ((3, "acies/flourish"),), "cone_45_3"),
    Move("acies_slide", "acies", ((1, "acies/slide"),), "single_3"),
    # abilities (weapons:ability/acies)
    Move("acies_puncture", "acies", ((3, "weapons:ability/acies/puncture/hit"),), "single_3"),
    Move("acies_whirl", "acies", ((0, "weapons:ability/acies/whirling_blades/go"), (None, "weapons:ability/acies/whirling_blades/cut"),
                                  (7, "weapons:ability/acies/whirling_blades/done"))),
    Move("acies_eviscerate", "acies", ((5, "weapons:ability/acies/eviscerate/hit"),), "single_3", animation="acies_coup"),
    Move("acies_flurry", "acies", ((2, "weapons:ability/acies/blade_flurry/stab"),), "single_3"),
    Move("acies_flurry_left", "acies", ((2, "weapons:ability/acies/blade_flurry/stab"),), "single_3"),
    Move("acies_parry", "acies", ((None, "weapons:ability/acies/riposte/guarding"),), hold=True),
    Move("acies_riposte", "acies", animation="acies_flourish"),
    Move("acies_fan", "acies", ((2, "weapons:ability/acies/fan_of_knives/throw"),), animation="acies_flourish"),
    Move("acies_double", "acies", ((1, "weapons:ability/acies/shadow_double/leave"),), animation="acies_cast"),
    Move("acies_umbral", "acies", ((1, "weapons:ability/acies/umbral_blades/raise"),), animation="acies_cast"),
    # ultimates (weapons:ability/acies)
    Move("acies_sentence", "acies", ((1, "weapons:ability/acies/death_sentence/mark"),), animation="acies_cast"),
    Move("acies_spree", "acies", animation="acies_puncture"),
    Move("acies_nightfall", "acies", ((1, "weapons:ability/acies/nightfall/fall"),), animation="acies_cast"),
    # the weapon while the ultimate is charged (weapons:ability/charge/*): nothing waits for it
    Move("acies_ultimate", "acies"),
    Move("gladius_sweep", "gladius", ((3, "gladius/sweep"),), "cone_45_3"),
    Move("gladius_sweep_left", "gladius", ((3, "gladius/sweep"),), "cone_45_3"),
    Move("gladius_wide", "gladius", ((3, "gladius/sweep"),), "cone_75_3"),
    Move("gladius_wide_left", "gladius", ((3, "gladius/sweep"),), "cone_75_3"),
    Move("gladius_thrust", "gladius", ((3, "gladius/thrust"),), "line_5"),
    Move("gladius_blow", "gladius", ((3, "gladius/blow"),), "cone_45_3"),
    Move("gladius_spin", "gladius", ((4, "gladius/spin"),), "circle_3"),
    Move("gladius_land", "gladius", ((2, "gladius/spin"),), "circle_3"),
    Move("gladius_guard", "gladius", ((None, "gladius/guarding"),), hold=True),
    Move("gladius_dive", "gladius", ((None, "gladius/diving"),), hold=True),
    # abilities (weapons:ability/gladius)
    Move("gladius_mortal", "gladius", ((4, "weapons:ability/gladius/mortal_strike/hit"),), "cone_45_3", animation="gladius_blow"),
    Move("gladius_edge", "gladius", ((4, "weapons:ability/gladius/sweeping_edge/hit"),), animation="gladius_spin"),
    Move("gladius_sunder", "gladius", ((3, "weapons:ability/gladius/sunder/hit"),), "single_3", animation="gladius_thrust"),
    Move("gladius_judgment", "gladius", ((2, "weapons:ability/gladius/judgment/throw"),), animation="gladius_cast"),
    Move("gladius_consecrate", "gladius", ((2, "weapons:ability/gladius/consecration/bless"),), animation="gladius_cast"),
    Move("gladius_storm", "gladius", ((2, "weapons:ability/gladius/divine_storm/burst"),), animation="gladius_cast"),
    Move("gladius_wind", "gladius", ((3, "weapons:ability/gladius/wind_slash/cut"),), animation="gladius_sweep"),
    Move("gladius_dash", "gladius", ((0, "weapons:ability/gladius/dash_strike/go"), (8, "weapons:ability/gladius/dash_strike/hit")), "cone_45_3"),
    Move("gladius_rising", "gladius", ((2, "weapons:ability/gladius/rising_cut/hit"),), "cone_45_3"),
    # ultimates (weapons:ability/gladius)
    Move("gladius_storm_spin", "gladius", hold=True, animation="gladius_spin"),
    Move("gladius_wrath", "gladius", ((2, "weapons:ability/gladius/avenging_wrath/rise"),), animation="gladius_cast"),
    Move("gladius_cuts", "gladius", animation="gladius_spin"),
    Move("gladius_ultimate", "gladius"),
    Move("gravis_swing", "gravis", ((4, "gravis/swing"),), "cone_60_3"),
    Move("gravis_swing_back", "gravis", ((4, "gravis/swing"), (9, "gravis/backhand")), "cone_60_3"),
    Move("gravis_charge", "gravis", ((None, "gravis/charging"),), hold=True),
    Move("gravis_shoulder", "gravis", ((1, "gravis/shoulder"),), "cone_60_3"),
    Move("gravis_spin", "gravis", ((5, "gravis/spin"),), "circle_3"),
    Move("gravis_pound", "gravis", ((4, "gravis/pound"),)),
    Move("gravis_pound_back", "gravis", ((4, "gravis/pound"), (10, "gravis/backhand")), "cone_60_3"),
    Move("gravis_smash", "gravis", ((4, "gravis/smash"),), "line_4"),
    Move("gravis_smash_back", "gravis", ((4, "gravis/smash"), (10, "gravis/backhand")), "line_4"),
    # abilities (weapons:ability/gravis)
    Move("gravis_leap", "gravis", ((0, "weapons:ability/gravis/leap_slam/go"), (None, "weapons:ability/gravis/leap_slam/leaping")), hold=True),
    Move("gravis_slam", "gravis", ((0, "weapons:ability/gravis/leap_slam/slam"),)),
    Move("gravis_thirst", "gravis", ((4, "weapons:ability/gravis/bloodthirst/hit"),), "cone_60_3", animation="gravis_swing"),
    Move("gravis_cry", "gravis", ((2, "weapons:ability/gravis/intimidating_cry/roar"),), animation="gravis_cast"),
    Move("gravis_rush", "gravis", ((0, "weapons:ability/gravis/bull_rush/go"), (None, "weapons:ability/gravis/bull_rush/carry"),
                                   (10, "weapons:ability/gravis/bull_rush/done"))),
    Move("gravis_brace", "gravis", hold=True),
    Move("gravis_release", "gravis", ((4, "weapons:ability/gravis/brace/swing"),), "cone_60_3", animation="gravis_swing"),
    Move("gravis_challenge", "gravis", ((2, "weapons:ability/gravis/challenge/shout"),), animation="gravis_cast"),
    Move("gravis_fissure", "gravis", ((4, "weapons:ability/gravis/fissure/open"),), "line_10", animation="gravis_smash"),
    Move("gravis_totem", "gravis", ((4, "weapons:ability/gravis/ancestral_totem/plant"),), animation="gravis_pound"),
    Move("gravis_clap", "gravis", ((4, "weapons:ability/gravis/thunderclap/clap"),), animation="gravis_pound"),
    # ultimates (weapons:ability/gravis)
    Move("gravis_berserk", "gravis", ((2, "weapons:ability/gravis/berserk/roar"),), animation="gravis_cast"),
    Move("gravis_unbreakable", "gravis", ((2, "weapons:ability/gravis/unbreakable/stand"),), animation="gravis_cast"),
    Move("gravis_cataclysm", "gravis", ((4, "weapons:ability/gravis/cataclysm/strike"),), animation="gravis_pound"),
    Move("gravis_ultimate", "gravis"),
    Move("hasta_thrust", "hasta", ((3, "hasta/thrust"),), "line_4"),
    Move("hasta_thrust_high", "hasta", ((3, "hasta/thrust"),), "line_4"),
    Move("hasta_charge", "hasta", ((None, "hasta/charging"),), hold=True),
    Move("hasta_long", "hasta", ((2, "hasta/long"),), "line_7"),
    Move("hasta_low", "hasta", ((3, "hasta/low"),), "cone_60_4"),
    Move("hasta_arc", "hasta", ((3, "hasta/arc"),), "cone_75_4"),
    Move("hasta_arc_left", "hasta", ((3, "hasta/arc"),), "cone_75_4"),
    Move("hasta_prongs", "hasta", ((3, "hasta/prongs"),), "wide_4"),
    Move("hasta_throw", "hasta", ((2, "hasta/throw"),)),
    Move("hasta_flight", "hasta", ((None, "hasta/flying"),), hold=True),
    Move("hasta_return", "hasta", ((None, "hasta/returning"),), hold=True, animation="hasta_flight"),
    Move("hasta_catch", "hasta"),
    # abilities (weapons:ability/hasta)
    Move("hasta_harpoon", "hasta", ((2, "weapons:ability/hasta/harpoon/throw"),), animation="hasta_long"),
    Move("hasta_trap", "hasta", ((2, "weapons:ability/hasta/wildfire_trap/throw"),), animation="hasta_cast"),
    Move("hasta_field", "hasta", ((3, "weapons:ability/hasta/spearfield/plant"),), animation="hasta_plant"),
    Move("hasta_reap", "hasta", ((3, "weapons:ability/hasta/reap/sweep"),), "cone_90_2.5", animation="hasta_arc"),
    Move("hasta_grip", "hasta", ((2, "weapons:ability/hasta/death_grip/pull"),), animation="hasta_cast"),
    Move("hasta_rend", "hasta", ((2, "weapons:ability/hasta/soul_rend/loose"),), animation="hasta_cast"),
    Move("hasta_rip", "hasta", ((0, "weapons:ability/hasta/riptide/go"), (None, "weapons:ability/hasta/riptide/cut"), (10, "weapons:ability/hasta/riptide/done"))),
    Move("hasta_pool", "hasta", ((2, "weapons:ability/hasta/whirlpool/open"),), animation="hasta_cast"),
    Move("hasta_lance", "hasta", ((2, "weapons:ability/hasta/storm_lance/throw"),), animation="hasta_long"),
    # ultimates (weapons:ability/hasta)
    Move("hasta_skewer", "hasta", ((2, "weapons:ability/hasta/skewer/hurl"),), animation="hasta_long"),
    Move("hasta_army", "hasta", ((2, "weapons:ability/hasta/army_of_the_dead/raise"),), animation="hasta_cast"),
    Move("hasta_tide", "hasta", ((2, "weapons:ability/hasta/tidal_wave/roll"),), animation="hasta_cast"),
    Move("hasta_ultimate", "hasta"),
    Move("telum_shot", "telum", ((0, "telum/loose"),)),
    Move("telum_double", "telum", ((0, "telum/loose"), (2, "telum/loose")), animation="telum_shot"),
    Move("telum_charge", "telum", ((None, "telum/drawing"),), hold=True),
    Move("telum_lob", "telum", ((0, "telum/lob"),)),
    Move("telum_whistle", "telum", ((0, "telum/whistle"),), animation="telum_shot"),
    # abilities (weapons:ability/telum)
    Move("telum_pierce", "telum", ((0, "weapons:ability/telum/piercing_shot/loose"),), animation="telum_shot"),
    Move("telum_barrage", "telum", tuple((tick, "weapons:ability/telum/barrage/loose") for tick in (0, 2, 4, 6, 8))),
    Move("telum_explosive", "telum", ((0, "weapons:ability/telum/explosive_arrow/loose"),), animation="telum_shot"),
    Move("telum_mine", "telum", ((0, "weapons:ability/telum/blast_mine/throw"),), animation="telum_lob"),
    Move("telum_mark", "telum", ((0, "weapons:ability/telum/sniper_s_mark/mark"),), animation="telum_point"),
    Move("telum_call", "telum", ((0, "weapons:ability/telum/call_wolf/call"),)),
    Move("telum_hawk", "telum", ((0, "weapons:ability/telum/hawk_strike/send"),), animation="telum_cut"),
    Move("telum_command", "telum", ((0, "weapons:ability/telum/kill_command/command"),), animation="telum_cut"),
    Move("telum_build", "telum", ((0, "weapons:ability/telum/ballista/build"),), animation="telum_plant"),
    # ultimates (weapons:ability/telum)
    Move("telum_aim", "telum", hold=True, animation="telum_charge"),
    Move("telum_snipe", "telum", ((0, "weapons:ability/telum/snipe/loose"),), animation="telum_shot"),
    Move("telum_stampede", "telum", ((0, "weapons:ability/telum/stampede/charge"),), animation="telum_shot"),
    Move("telum_rain", "telum", ((0, "weapons:ability/telum/blast_rain/mark"),), animation="telum_lob"),
    Move("telum_ultimate", "telum"),
    Move("focus_bolt", "focus", ((0, "focus/bolt"),)),
    Move("focus_fan", "focus", ((0, "focus/fan"),)),
    Move("focus_charge", "focus", ((None, "focus/charging"),), hold=True),
    Move("focus_release", "focus", ((1, "focus/bolt"),)),
    Move("focus_beam", "focus", ((0, "focus/beam"),), "line_20"),
    Move("focus_barrage", "focus", ((0, "focus/volley"), (1, "focus/volley"), (2, "focus/volley"), (3, "focus/volley"))),
    # abilities (weapons:ability/focus)
    Move("focus_fireball", "focus", ((1, "weapons:ability/focus/fireball/cast"),), animation="focus_release"),
    Move("focus_wall", "focus", ((2, "weapons:ability/focus/flame_wall/raise"),), animation="focus_cast"),
    Move("focus_pour", "focus", hold=True),
    Move("focus_missiles", "focus", hold=True, animation="focus_pour"),
    Move("focus_orb", "focus", ((1, "weapons:ability/focus/arcane_orb/loose"),), animation="focus_release"),
    Move("focus_smite", "focus", ((2, "weapons:ability/focus/smite/call"),), animation="focus_cast"),
    Move("focus_sanctuary", "focus", ((2, "weapons:ability/focus/sanctuary/bless"),), animation="focus_cast"),
    Move("focus_gather", "focus", hold=True, animation="focus_charge"),
    Move("focus_ire", "focus", ((1, "weapons:ability/focus/divine_ire/beam"),), "line_25", animation="focus_release"),
    # ultimates (weapons:ability/focus)
    Move("focus_meteor", "focus", ((2, "weapons:ability/focus/meteor/call"),), animation="focus_cast"),
    Move("focus_surge", "focus", ((2, "weapons:ability/focus/arcane_surge/rise"),), animation="focus_cast"),
    Move("focus_hymn", "focus", hold=True, animation="focus_pour"),
    Move("focus_ultimate", "focus"),
]


def move_id(name: str) -> int:
    """Value of weapons.move while the move is in progress."""
    return [move.name for move in MOVES].index(name) + 1


def event_function(name: str) -> str:
    """The function of an event of a move: of the moves (weapons:move/<name>) unless named in full."""
    return name if ":" in name else f"weapons:move/{name}"


def lowered(name: str, ticks: int = LOWER_TICKS) -> dict[str, Any]:
    """What a display merges to go back, in `ticks` ticks, to the first pose of an animation:
    the pose a weapon is left in after an attack, for the ones that start from it."""
    return {"transformation": _transformation(ANIMATIONS[name].keys[0][1]), "interpolation_duration": Int(ticks), "start_interpolation": Int(0)}


# ------------------------------------------------------------------ hit areas
class Area(NamedTuple):
    """Entities touched get the tag weapons.target (weapons:move/area/<name>): points every
    AREA_STEP blocks along lines from the eyes, each line stopping at the first solid block.
    single: the first entity on the view line.  line: every entity on it.
    cone: lines fanned `half_angle` degrees to each side.  wide: `lanes` lines side by side.
    circle: lines all around, level, at the height of the chest."""

    shape: str
    reach: float
    half_angle: int = 0
    lanes: int = 1


AREA_STEP = 0.5
AREAS = {
    "single_3": Area("single", 3), "single_5": Area("single", 5),
    "line_4": Area("line", 4), "line_5": Area("line", 5), "line_6": Area("line", 6), "line_7": Area("line", 7), "line_20": Area("line", 20),
    "cone_45_3": Area("cone", 3, 45), "cone_45_5": Area("cone", 5, 45), "cone_75_3": Area("cone", 3, 75),
    "cone_60_3": Area("cone", 3, 60), "cone_60_4": Area("cone", 4, 60), "cone_60_5": Area("cone", 5, 60),
    "cone_75_4": Area("cone", 4, 75),
    "wide_4": Area("wide", 4, lanes=3),
    "circle_3": Area("circle", 3),
    # abilities: Fissure (drawn in the sheet of its move: its line runs on the ground,
    # weapons:ability/gravis/fissure), Divine Ire, Incinerate, Reap (half a circle 5 blocks wide)
    "line_10": Area("line", 10), "line_25": Area("line", 25),
    # Tectonic Shift (nodes/gravis_earthshaker): Overhead Smash half longer (line_6)
    "cone_25_6": Area("cone", 6, 25), "cone_90_2.5": Area("cone", 2.5, 90),
}


def rays(area: Area) -> list[tuple[int, float]]:
    """The lines of an area: yaw from the view (degrees), and blocks to the side."""
    if area.shape == "wide":
        return [(0, lane - (area.lanes - 1) / 2) for lane in range(area.lanes)]
    # lines close enough that an entity one block wide at the far end is on one of them
    step = 15 if area.reach <= 3.5 else 10
    if area.shape == "circle":
        return [(yaw, 0.0) for yaw in range(-180, 180, step)]
    if area.shape == "cone":
        count = math.ceil(area.half_angle / step)
        return [(round(area.half_angle * index / count), 0.0) for index in range(-count, count + 1)]
    return [(0, 0.0)]


def points(area: Area) -> list[float]:
    """Distances along a line of the points checked."""
    return [AREA_STEP * index for index in range(1, round(area.reach / AREA_STEP) + 1)]


# ------------------------------------------------------------------ projectiles that leave the weapon
# A projectile starts on the view line, TRAIL_START blocks ahead of the eyes, and what it hits
# does not depend on the weapon. Only its trail starts at the weapon: at the point LEAVES of the
# way from the grip to the tip (the grip of a bow, the head of a staff), from where it closes in
# on the path of the projectile and joins it TRAIL_JOIN blocks on. To tune.
LEAVES = {"telum": 0.0, "focus": 0.88}
TRAIL_START = 0.3
TRAIL_JOIN = 8.0


def trail(move: str, yaw: float, pitch: float, step: float) -> list[tuple[int, float, float]]:
    """The trail of a projectile shot while the weapon is in the first pose of `move`, along the
    view turned by yaw and pitch. For each of its first steps (of `step` blocks) that draws a
    particle: the number of the step (from 1), and where the particle goes, in blocks to the
    left of the projectile and above it. The steps before the weapon draw nothing."""
    shot = [entry for entry in MOVES if entry.name == move][0]
    leaves = _placer(shot.frames.state(0))((0.0, LEAVES[shot.category] * _reach(shot.category), 0.0))
    heading = _mul(_rotation("y", -yaw), _rotation("x", pitch))  # the frame of the projectile, in the view
    from_start = (leaves[0], leaves[1], leaves[2] - TRAIL_START)
    aside, above, ahead = (dot(tuple(row[axis] for row in heading), from_start) for axis in range(3))
    spots = []
    for index in range(1, round(TRAIL_JOIN / step) + 1):
        flown = index * step
        if flown >= ahead:
            share = 1 - (flown - ahead) / (TRAIL_JOIN - ahead)
            spots.append((index, round(aside * share, 3), round(above * share, 3)))
    return spots


# ------------------------------------------------------------------ previews
FRAME = (192, 100)  # the player's view, about as wide as the game window
TOP = (192, 130)  # from above
FOV = 70  # vertical, degrees
TOP_ZOOM = 30  # pixels per block
MAX_FRAMES = 10
MAX_TEXELS = 32  # per side of a face
NEAR = 0.05  # blocks: nearer to the eyes than this is not drawn
BACKGROUND = (26, 27, 33, 255)
SKY = (84, 96, 120, 255)
GROUND = (62, 68, 66, 255)
C_GUIDE = (86, 90, 104, 255)
C_EVENT = (236, 96, 72, 255)
C_TEXT = (214, 216, 224, 255)
C_AREA = (120, 96, 60, 255)


class _Texel(NamedTuple):
    corners: tuple[Vector, ...]  # weapon space
    colour: tuple[int, int, int, int]


def _texels(pack: ResourcePack, model_id: str, hold: HoldModel) -> list[_Texel]:
    """The pixels of the faces of a model, each a small square in the weapon space (at most
    MAX_TEXELS per side of a face; the rotation of a face's texture is not followed)."""
    model = pack.model(model_id)
    texels = []
    for element in model["elements"]:
        low, high = element["from"], element["to"]
        turn = _element_transform(element)
        for direction, face in element.get("faces", {}).items():
            origin, right, _, down = (turn(tuple((low, high)[c[i]][i] for i in range(3))) for c in FACES[direction][0])
            texture = pack.texture(_resolve(model["textures"], face["texture"]))
            pixels = texture.load()
            u1, v1, u2, v2 = face.get("uv", _default_uv(direction, low, high))
            columns = min(MAX_TEXELS, max(1, round(abs(u2 - u1) / 16 * texture.width)))
            rows = min(MAX_TEXELS, max(1, round(abs(v2 - v1) / 16 * texture.height)))

            def at(across: float, along: float) -> Vector:
                return hold.place(tuple(origin[i] + (right[i] - origin[i]) * across + (down[i] - origin[i]) * along for i in range(3)))

            for row in range(rows):
                for column in range(columns):
                    u = (u1 + (u2 - u1) * (column + 0.5) / columns) / 16 * texture.width
                    v = (v1 + (v2 - v1) * (row + 0.5) / rows) / 16 * texture.height
                    colour = pixels[min(texture.width - 1, max(0, int(u))), min(texture.height - 1, max(0, int(v)))]
                    if colour[3] < CUTOUT:
                        continue
                    left, top = column / columns, row / rows
                    corners = (at(left, top), at(left + 1 / columns, top), at(left + 1 / columns, top + 1 / rows), at(left, top + 1 / rows))
                    texels.append(_Texel(corners, colour))
    return texels


def _placer(state: State):
    """Weapon space → the frame of the player's view (the player looks level)."""
    aim = _mul(_rotation("y", -state.aim[0]), _rotation("x", state.aim[1]))
    turn = _mul(aim, state.rotation)
    hand = _apply(aim, state.hand)

    def place(point: Vector) -> Vector:
        held = _apply(turn, point)
        return (held[0] * state.scale + hand[0], held[1] * state.scale + hand[1], held[2] * state.scale + hand[2])

    return place


def _frame(texels: list[_Texel], state: State, area: Area | None, length: float) -> Image.Image:
    """One moment of a move: the player's view above, the view from above below."""
    image = Image.new("RGBA", (FRAME[0], FRAME[1] + TOP[1]), BACKGROUND)
    draw = ImageDraw.Draw(image)
    draw.rectangle((0, 0, FRAME[0] - 1, FRAME[1] // 2), fill=SKY)
    draw.rectangle((0, FRAME[1] // 2, FRAME[0] - 1, FRAME[1] - 1), fill=GROUND)
    focal = FRAME[1] / 2 / math.tan(math.radians(FOV / 2))
    _placed = _placer(state)
    drawn = []
    for texel in texels:
        seen = [_placed(corner) for corner in texel.corners]
        if min(point[2] for point in seen) < NEAR:
            continue  # behind the eyes
        polygon = [(FRAME[0] / 2 - point[0] * focal / point[2], FRAME[1] / 2 - point[1] * focal / point[2]) for point in seen]
        if max(x for x, _ in polygon) < 0 or min(x for x, _ in polygon) > FRAME[0] or max(y for _, y in polygon) < 0 or min(y for _, y in polygon) > FRAME[1]:
            continue
        drawn.append((sum(point[2] for point in seen), polygon, texel.colour))
    view = Image.new("RGBA", FRAME, (0, 0, 0, 0))
    view_draw = ImageDraw.Draw(view)
    for _, polygon, colour in sorted(drawn, key=lambda entry: -entry[0]):
        view_draw.polygon(polygon, fill=colour)
    image.alpha_composite(view, (0, 0))
    centre = (FRAME[0] // 2, FRAME[1] // 2)
    draw.line((centre[0] - 3, centre[1], centre[0] + 3, centre[1]), fill=C_TEXT)
    draw.line((centre[0], centre[1] - 3, centre[0], centre[1] + 3), fill=C_TEXT)

    origin = (TOP[0] / 2, FRAME[1] + TOP[1] - 34)

    def above(point: Vector) -> tuple[float, float]:
        return (origin[0] - point[0] * TOP_ZOOM, origin[1] - point[2] * TOP_ZOOM)

    if area is not None:
        for yaw, side in rays(area):
            angle = math.radians(yaw)
            start = (side, 0.0, 0.0)
            end = (side - math.sin(angle) * area.reach, 0.0, math.cos(angle) * area.reach)
            draw.line((*above(start), *above(end)), fill=C_AREA)
    draw.ellipse((origin[0] - 9, origin[1] - 9, origin[0] + 9, origin[1] + 9), outline=C_GUIDE)
    draw.line((origin[0], origin[1], origin[0], origin[1] - 14), fill=C_GUIDE)
    grip, tip = _placed((0.0, 0.0, 0.0)), _placed((0.0, length, 0.0))
    middle, edge = _placed((0.0, length * 0.6, 0.0)), _placed((0.0, length * 0.6, 0.18))
    draw.line((*above(grip), *above(tip)), fill=C_TEXT, width=2)
    draw.line((*above(middle), *above(edge)), fill=C_EVENT)
    draw.ellipse((above(grip)[0] - 2, above(grip)[1] - 2, above(grip)[0] + 2, above(grip)[1] + 2), fill=C_EVENT)
    return image


def preview(pack: ResourcePack, model_id: str, hold: HoldModel, length: float, category: str) -> Image.Image:
    """The moves of a category, one row each: a frame per tick (the player's view, and from
    above with the weapon as a line, its leading side as a tick mark, and the area of the hit).
    The ticks of the events have a red bar."""
    texels = _texels(pack, model_id, hold)
    moves = [move for move in MOVES if move.category == category]
    label_height = 12
    row_height = FRAME[1] + TOP[1] + label_height
    sheet = Image.new("RGBA", (FRAME[0] * MAX_FRAMES, row_height * len(moves)), BACKGROUND)
    draw = ImageDraw.Draw(sheet)
    for row, move in enumerate(moves):
        frames = move.frames
        ticks = list(range(frames.end + 1))
        if len(ticks) > MAX_FRAMES:
            ticks = [round(index * frames.end / (MAX_FRAMES - 1)) for index in range(MAX_FRAMES)]
        events = {tick for tick, _ in move.events if tick is not None}
        top = row * row_height
        for column, tick in enumerate(ticks):
            area = AREAS[move.area] if move.area else None
            sheet.paste(_frame(texels, frames.state(tick), area, length), (column * FRAME[0], top + label_height))
            draw.text((column * FRAME[0] + 3, top), f"{move.name}  {tick}" if column == 0 else str(tick), fill=C_TEXT)
            if tick in events:
                draw.rectangle((column * FRAME[0], top + label_height, (column + 1) * FRAME[0] - 1, top + label_height + 2), fill=C_EVENT)
            draw.line((column * FRAME[0], top + label_height, column * FRAME[0], top + row_height), fill=BACKGROUND)
    return sheet
