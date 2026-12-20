"""The weight of a blow (weapons:impact/*, docs/combat): what makes it felt beyond its effect
sprite. An ability asks for it with `impact(kind, power)` (module weapons:impact) where and
when a blow lands; from the kind and the power of the blow come

  sounds     layers of the game's sounds, deeper and louder with the power
  particles  dust, sparks, a flash
  ground     the ground heaves and no block of the world is changed: in a crater around the
             point that is struck, or in a trench ahead of it, the blocks of the ground rise
             and tilt (copies of them, drawn over them, that sink back after a while), the
             whole blocks that stand on the ground there are chipped (cracks drawn on them),
             and pieces of the struck block fly up
  shake      the view of the players near the blow shakes: the game turns it by a small
             angle every tick, back and forth, less and less, and leaves it where it was

Everything here is a choice to tune (Proposed): no text of the game design gives these numbers.
This file has what the build and the checks share; the functions are in
src/data/weapons/function/impact/.
"""

import math
import random
from pathlib import Path
from typing import Any, NamedTuple

from nbtlib import Float, Int

__all__ = [
    "IMPACT_OBJECTIVES", "KINDS", "POWERS", "Sound", "Puff", "Impact", "SOUNDS", "PUFFS", "CRATER", "MAX_CRATER", "MAX_TRENCH", "SHAKE", "SHAKE_REACH",
    "SHAKE_KEPT", "SHAKE_END", "SHAKE_TURNS", "SHAKE_RINGS", "GROUND", "RISE_TICKS", "SINK_TICKS", "HOLD", "HOLD_SPREAD", "SUNK", "SUNK_SIZE", "VARIANTS", "CHIP_HIGH",
    "CHIP_STAGES", "CHIP_SIZE", "CHIP_STEP", "CHIP_TEXTURES", "CHIP_ITEM", "RUBBLE", "RUBBLE_UP", "RUBBLE_DOWN", "LEGACY_GROUND", "LEGACY_BROKEN", "Column",
    "Piece", "crater_columns", "trench_columns", "rubble", "turned", "impact_of", "reached_craters", "shake_path", "rest_data", "heave_data", "sink_data", "piece_start",
    "piece_data", "chip_data",
]

IMPACT_OBJECTIVES = [
    "weapons.heave",  # on the copy of a block of the ground, on a piece thrown up, on the cracks of a chipped block: ticks since the blow
    "weapons.heave.end",  # the tick of it on which the copy sinks back (then the one on which it is gone), the cracks go
    "weapons.chip",  # on the cracks of a chipped block: their look, 0 (lightest) to CHIP_STAGES - 1
    "weapons.broken",  # on the record of a block an older version of the pack broke: which block (LEGACY_BROKEN)
    "weapons.shake",  # on a player: how far the shake turns the view now, hundredths of a degree
    "weapons.shake.x", "weapons.shake.y",  # where the shake has the view now, from where the player holds it (yaw, pitch)
    "weapons.shake.step",  # ticks the shake has lasted: each tick has its direction (SHAKE_TURNS)
]

# ------------------------------------------------------------------ kinds and powers
# 1: a blow that lands (most abilities); 2: a heavy blow (a slam, an explosion, the last hit
# of an ability); 3: an ultimate
POWERS = (1, 2, 3)


class Sound(NamedTuple):
    name: str
    volume: float  # above 1 it is heard farther (16 blocks for each 1)
    pitch: float


class Puff(NamedTuple):
    """Particles of the game around the blow."""

    particle: str
    count: int
    spread: float = 0.0  # blocks around the place, along the ground
    high: float = 0.0  # and in height
    speed: float = 0.0
    up: float = 0.0  # blocks above the place of the blow
    colour: tuple[float, float, float] | None = None  # of a flash


def _flash(up: float, colour: tuple[float, float, float] = (1.0, 1.0, 1.0)) -> Puff:
    return Puff("flash", 1, up=up, colour=colour)


# The kinds of blow. Ground kinds are drawn at the ground (the place of the blow is the point
# of the ground that is struck), the others one block above the place (the feet of who is hit).
SOUNDS: dict[str, dict[int, tuple[Sound, ...]]] = {
    "slam": {  # a weapon, a body or a rock on the ground
        1: (Sound("item.mace.smash_ground", 0.8, 0.9),),
        2: (Sound("item.mace.smash_ground_heavy", 1.0, 0.8), Sound("entity.generic.explode", 0.5, 0.6)),
        3: (Sound("item.mace.smash_ground_heavy", 1.6, 0.6), Sound("entity.generic.explode", 1.2, 0.5), Sound("entity.wither.break_block", 0.8, 0.6),
            Sound("entity.lightning_bolt.thunder", 0.5, 0.5)),
    },
    "blast": {  # an explosion
        1: (Sound("entity.generic.explode", 0.5, 1.4),),
        2: (Sound("entity.generic.explode", 1.0, 0.9), Sound("entity.dragon_fireball.explode", 0.6, 0.8)),
        3: (Sound("entity.generic.explode", 1.6, 0.5), Sound("entity.dragon_fireball.explode", 1.2, 0.6), Sound("entity.wither.break_block", 0.8, 0.5)),
    },
    "cut": {  # an edge through an enemy
        1: (Sound("entity.player.attack.crit", 0.7, 0.9),),
        2: (Sound("entity.player.attack.crit", 1.0, 0.7), Sound("item.trident.hit", 0.7, 0.7)),
        3: (Sound("entity.player.attack.crit", 1.2, 0.5), Sound("item.trident.hit", 1.0, 0.5), Sound("entity.zombie.attack_iron_door", 0.6, 0.5)),
    },
    "thrust": {  # a point through an enemy: a spear, an arrow that lands hard
        1: (Sound("item.trident.hit", 0.8, 1.1),),
        2: (Sound("item.trident.hit", 1.0, 0.8), Sound("entity.player.attack.knockback", 0.8, 0.7)),
        3: (Sound("item.trident.hit", 1.3, 0.5), Sound("entity.zombie.attack_iron_door", 0.8, 0.5), Sound("entity.generic.explode", 0.6, 1.2)),
    },
    "thunder": {  # lightning
        1: (Sound("entity.lightning_bolt.impact", 0.6, 1.4),),
        2: (Sound("entity.lightning_bolt.impact", 1.0, 1.0), Sound("entity.lightning_bolt.thunder", 0.6, 1.3)),
        3: (Sound("entity.lightning_bolt.impact", 1.4, 0.7), Sound("entity.lightning_bolt.thunder", 1.2, 0.8), Sound("item.trident.thunder", 1.0, 0.7)),
    },
    "magic": {  # a burst of arcane force
        1: (Sound("entity.evoker.cast_spell", 0.7, 1.3),),
        2: (Sound("entity.evoker.cast_spell", 1.0, 1.0), Sound("block.respawn_anchor.deplete", 0.7, 1.2)),
        3: (Sound("entity.evoker.cast_spell", 1.2, 0.7), Sound("block.respawn_anchor.deplete", 1.0, 0.7), Sound("entity.warden.sonic_boom", 0.7, 1.3)),
    },
    "roar": {  # a shout, a rage, a wave of air from a body
        1: (Sound("entity.ender_dragon.flap", 0.8, 0.7),),
        2: (Sound("entity.ender_dragon.flap", 1.0, 0.5), Sound("entity.ravager.roar", 0.6, 0.6)),
        3: (Sound("entity.ender_dragon.growl", 0.8, 0.8), Sound("entity.ravager.roar", 1.0, 0.5), Sound("entity.warden.sonic_boom", 0.6, 0.6)),
    },
    "wave": {  # water
        1: (Sound("entity.generic.splash", 0.8, 0.9),),
        2: (Sound("entity.generic.splash", 1.0, 0.7), Sound("item.trident.riptide_2", 0.7, 0.7)),
        3: (Sound("entity.generic.splash", 1.4, 0.5), Sound("item.trident.riptide_3", 1.0, 0.6), Sound("entity.generic.explode", 0.7, 0.6)),
    },
    "dark": {  # shadow, souls
        1: (Sound("entity.warden.attack_impact", 0.8, 1.0),),
        2: (Sound("entity.warden.attack_impact", 1.0, 0.7), Sound("entity.wither.break_block", 0.5, 0.8)),
        3: (Sound("entity.warden.attack_impact", 1.3, 0.5), Sound("entity.wither.break_block", 0.9, 0.6), Sound("entity.warden.sonic_boom", 0.8, 0.6)),
    },
    "holy": {  # light
        1: (Sound("block.beacon.power_select", 0.6, 1.6),),
        2: (Sound("block.beacon.power_select", 0.9, 1.2), Sound("block.bell.use", 0.6, 0.8)),
        3: (Sound("block.beacon.power_select", 1.2, 0.8), Sound("block.bell.use", 1.0, 0.5), Sound("entity.lightning_bolt.thunder", 0.7, 1.4)),
    },
    "shot": {  # a heavy shot leaving the weapon
        1: (Sound("item.crossbow.shoot", 0.8, 0.7),),
        2: (Sound("item.crossbow.shoot", 1.0, 0.5), Sound("entity.firework_rocket.blast", 0.7, 0.7)),
        3: (Sound("entity.firework_rocket.large_blast", 1.0, 0.6), Sound("entity.warden.sonic_boom", 0.8, 1.2), Sound("entity.generic.explode", 0.6, 1.4)),
    },
}
KINDS = tuple(SOUNDS)
GROUND_KINDS = ("slam", "blast", "thunder", "wave", "roar")

PUFFS: dict[str, dict[int, tuple[Puff, ...]]] = {
    "slam": {
        1: (Puff("dust_plume", 8, 0.6, 0.1, 0.02, 0.2),),
        2: (Puff("dust_plume", 24, 1.5, 0.1, 0.03, 0.2), Puff("explosion", 1, up=0.5)),
        3: (Puff("campfire_cosy_smoke", 30, 3.0, 0.2, 0.03, 0.3), Puff("dust_plume", 60, 3.0, 0.2, 0.05, 0.2), Puff("explosion_emitter", 1, up=0.5), _flash(1.0)),
    },
    "blast": {
        1: (Puff("explosion", 1, up=0.5), Puff("smoke", 8, 0.3, 0.3, 0.05, 0.5)),
        2: (Puff("explosion", 4, 0.8, 0.4, up=0.6), Puff("lava", 8, 0.6, 0.2, up=0.3), _flash(1.0, (1.0, 0.85, 0.6))),
        3: (Puff("explosion_emitter", 1, up=0.5), Puff("lava", 20, 2.0, 0.3, up=0.3), Puff("large_smoke", 40, 2.5, 0.8, 0.06, 0.8), _flash(1.0, (1.0, 0.85, 0.6))),
    },
    "cut": {
        1: (Puff("crit", 6, 0.3, 0.4, 0.3, 1.0),),
        2: (Puff("crit", 14, 0.4, 0.5, 0.5, 1.0), Puff("sweep_attack", 1, up=1.0)),
        3: (Puff("crit", 30, 0.6, 0.6, 0.8, 1.0), Puff("sweep_attack", 3, 0.6, 0.4, up=1.0), _flash(1.0)),
    },
    "thrust": {
        1: (Puff("crit", 6, 0.2, 0.3, 0.4, 1.0),),
        2: (Puff("crit", 14, 0.3, 0.4, 0.6, 1.0), Puff("gust", 1, up=1.0)),
        3: (Puff("crit", 26, 0.4, 0.5, 0.9, 1.0), Puff("gust_emitter_small", 1, up=1.0), _flash(1.0)),
    },
    "thunder": {
        1: (Puff("electric_spark", 8, 0.3, 0.6, 0.6, 0.8),),
        2: (Puff("electric_spark", 20, 0.6, 0.9, 1.0, 0.8), _flash(1.0, (0.8, 0.9, 1.0))),
        3: (Puff("electric_spark", 50, 1.5, 1.2, 1.5, 0.8), Puff("explosion", 2, 0.8, 0.2, up=0.5), _flash(1.0, (0.8, 0.9, 1.0))),
    },
    "magic": {
        1: (Puff("enchanted_hit", 8, 0.3, 0.4, 0.3, 1.0),),
        2: (Puff("enchanted_hit", 18, 0.5, 0.5, 0.5, 1.0), Puff("end_rod", 8, 0.2, 0.2, 0.15, 1.0)),
        3: (Puff("end_rod", 30, 0.3, 0.3, 0.35, 1.0), Puff("enchanted_hit", 30, 1.0, 0.8, 0.8, 1.0), Puff("sonic_boom", 1, up=1.0), _flash(1.0, (0.85, 0.7, 1.0))),
    },
    "roar": {
        1: (Puff("gust", 1, up=1.0),),
        2: (Puff("gust_emitter_small", 1, up=1.0), Puff("dust_plume", 16, 1.5, 0.1, 0.03, 0.2)),
        3: (Puff("gust_emitter_large", 1, up=1.0), Puff("sonic_boom", 1, up=1.0), Puff("dust_plume", 40, 3.0, 0.1, 0.05, 0.2)),
    },
    "wave": {
        1: (Puff("splash", 24, 0.5, 0.2, 0.2, 0.3),),
        2: (Puff("splash", 60, 1.2, 0.3, 0.3, 0.3), Puff("bubble_pop", 16, 1.0, 0.5, 0.05, 0.6)),
        3: (Puff("splash", 140, 3.0, 0.4, 0.4, 0.3), Puff("cloud", 30, 2.5, 0.4, 0.08, 0.6), Puff("gust_emitter_small", 1, up=1.0)),
    },
    "dark": {
        1: (Puff("sculk_soul", 4, 0.3, 0.4, 0.03, 1.0),),
        2: (Puff("sculk_soul", 10, 0.5, 0.5, 0.05, 1.0), Puff("smoke", 24, 0.5, 0.6, 0.04, 1.0)),
        3: (Puff("sculk_soul", 24, 1.2, 0.8, 0.08, 1.0), Puff("large_smoke", 40, 1.5, 0.8, 0.05, 1.0), _flash(1.0, (0.6, 0.4, 0.9))),
    },
    "holy": {
        1: (Puff("end_rod", 6, 0.2, 0.4, 0.08, 1.0),),
        2: (Puff("end_rod", 16, 0.3, 0.6, 0.15, 1.0), _flash(1.0, (1.0, 0.95, 0.7))),
        3: (Puff("end_rod", 36, 0.5, 1.0, 0.3, 1.0), Puff("firework", 24, 0.2, 0.2, 0.25, 1.2), _flash(1.0, (1.0, 0.95, 0.7))),
    },
    "shot": {
        1: (Puff("cloud", 3, 0.1, 0.1, 0.02, 1.4),),
        2: (Puff("gust", 1, up=1.4), Puff("cloud", 6, 0.15, 0.15, 0.04, 1.4)),
        3: (Puff("sonic_boom", 1, up=1.4), Puff("gust_emitter_small", 1, up=1.4), _flash(1.4)),
    },
}
# the particles a Puff may name (module weapons:impact draws each with a command of its own)
PARTICLES = tuple(sorted({puff.particle for powers in PUFFS.values() for puffs in powers.values() for puff in puffs}))

# blocks across half a crater, by the kind and the power of the blow (0: the ground holds)
CRATER: dict[str, dict[int, int]] = {
    "slam": {1: 1, 2: 3, 3: 5},
    "blast": {1: 1, 2: 3, 3: 5},
    "thunder": {1: 1, 2: 2, 3: 3},
}
MAX_CRATER = 12
MAX_TRENCH = 16

# ------------------------------------------------------------------ the shake of the view
# How far the view is turned at first, hundredths of a degree, and within how many blocks of
# the blow (SHAKE_RINGS: the share of it by the distance).
SHAKE = {1: 35, 2: 100, 3: 220}
SHAKE_REACH = {1: 5, 2: 12, 3: 24}
SHAKE_RINGS = ((1 / 3, 1.0), (2 / 3, 0.6), (1.0, 0.3))  # (share of the reach, share of the shake)
SHAKE_KEPT = 78  # percent of itself the shake keeps each tick
SHAKE_END = 8  # at this many hundredths of a degree or less it is over
# the direction of each tick, hundredths of (yaw, pitch): each turned by the golden angle from
# the last, so two ticks in a row never pull the same way
SHAKE_TURNS = tuple((round(100 * math.cos(index * 2.39996)), round(80 * math.sin(index * 2.39996))) for index in range(8))


def shake_path(strength: int) -> list[tuple[int, int]]:
    """Where a shake that starts at `strength` has the view on each of its ticks, hundredths of
    a degree from where the player holds it (yaw, pitch): the last is (0, 0). What
    weapons:impact/shake computes, for the checks."""
    path, step = [], 0
    while strength >= 1:
        step += 1
        turn = SHAKE_TURNS[step % len(SHAKE_TURNS)]
        place = (turn[0] * strength // 100, turn[1] * strength // 100)
        strength = strength * SHAKE_KEPT // 100
        if strength <= SHAKE_END:
            strength, place = 0, (0, 0)
        path.append(place)
    return path


# ------------------------------------------------------------------ the ground that heaves
# No block of the world is changed. Around a blow the blocks of the ground rise: over each a
# copy of it (an item display that holds the block's own item) comes out of it, lifted and
# tilted, stays, and sinks back into it. The ground rises at the level of the blow, one or two
# blocks under it (a slope down) and, where the ground steps up, at the top of a step up to
# HEAVE_UP blocks high (the designer: not only the level where the blow fell); a block under
# the top of a step of two is chipped, and a higher wall is chipped instead of rising: cracks
# are drawn on its whole blocks (the game's own pictures of a block being mined).
#
# Ground: the whole blocks of the game a copy can stand in for (tools/game/blocks.py says
# which; tools/build_ground.py writes the list, tools/check_load.py checks it is the game's).
# HEAVES: what rises besides (the designer: the half blocks, the stairs, the other blocks that
# are not whole), each a copy that holds what mining it with silk touch gives, drawn as the
# game draws that item: a slab and a carpet as the block, a path and farmland as the dirt
# they give; the top half of a slab and stairs at the top turned upside down, stairs turned
# the way they face (their corners are drawn straight), a double slab as two halves. Only
# whole blocks are chipped: cracks are drawn as a whole block.
GROUND = tuple((Path(__file__).parent / "ground_blocks.txt").read_text(encoding="utf-8").split())
HEAVES = ("#minecraft:slabs", "#minecraft:stairs", "minecraft:farmland", "minecraft:dirt_path", "#minecraft:wool_carpets", "minecraft:moss_carpet", "minecraft:pale_moss_carpet")
HEAVE_UP = 2  # blocks: the highest step of the ground whose top rises (Proposed, to tune)
# the yaw of the copy of stairs for each way they face: the game draws an item display turned
# half a turn, and draws the item of stairs facing east
STAIRS_YAW = {"east": 180, "south": -90, "west": 0, "north": 90}

RISE_TICKS = 3  # ticks a block of the ground takes to rise
SINK_TICKS = 12  # ticks it takes to sink back
HOLD = {1: 50, 2: 80, 3: 120}  # ticks the ground stays heaved and the cracks stay, by the power of the blow
HOLD_SPREAD = 14  # each block waits up to this many ticks more: the ground does not settle at once
SUNK = 0.12  # blocks under the ground the copy of a block starts from and ends at: it is not seen there
SUNK_SIZE = 0.98  # times a block the copy is while it is sunk: no side of it lies in a side of its block that is seen (the two would flicker)
VARIANTS = 3  # heaps of one crater: a blow takes one by chance, turned by a quarter turn or more by chance
CHIP_HIGH = 3  # whole blocks, one on the other, a blow chips where one stands on the ground
CHIP_FIRST = 2  # the lightest cracks: this stage of the game's ten of a block being mined
CHIP_STAGES = 8  # looks of a chipped block, from the lightest (0) to the heaviest
CHIP_SIZE = 1.01  # times a block the cracks are drawn: just outside its faces
CHIP_STEP = 2  # looks lighter for each block higher on the ground
CHIP_TEXTURES = tuple(f"minecraft:block/destroy_stage_{CHIP_FIRST + stage}" for stage in range(CHIP_STAGES))
RUBBLE = {1: 3, 2: 6, 3: 10}  # pieces of the struck block a blow throws up, by its power
RUBBLE_UP = 4  # ticks a piece rises
RUBBLE_DOWN = 5  # ticks it falls
CHIP_ITEM = "weapons:thing/chip"  # the item model of the cracks: a block with the game's own cracks on each face
# The blocks a blow broke before the ground heaved instead (a record of each was left where it
# was, a marker tagged weapons.broken with the block's place + 1 in this list as its score
# weapons.broken; the first LEGACY_GROUND are ground, the others plants on it):
# weapons:impact/legacy puts back the ones a world still holds. To delete with it some day.
LEGACY_GROUND = 59
LEGACY_BROKEN = (
    "stone", "granite", "diorite", "andesite", "deepslate", "cobbled_deepslate", "tuff", "calcite", "dripstone_block", "cobblestone", "mossy_cobblestone",
    "dirt", "coarse_dirt", "rooted_dirt", "grass_block", "podzol", "mycelium", "dirt_path", "mud", "packed_mud", "clay", "moss_block", "pale_moss_block",
    "sand", "red_sand", "gravel", "sandstone", "red_sandstone", "snow_block", "ice", "packed_ice", "blue_ice",
    "terracotta", "white_terracotta", "orange_terracotta", "magenta_terracotta", "light_blue_terracotta", "yellow_terracotta", "lime_terracotta",
    "pink_terracotta", "gray_terracotta", "light_gray_terracotta", "cyan_terracotta", "purple_terracotta", "blue_terracotta", "brown_terracotta",
    "green_terracotta", "red_terracotta", "black_terracotta",
    "netherrack", "crimson_nylium", "warped_nylium", "soul_sand", "soul_soil", "basalt", "smooth_basalt", "blackstone", "magma_block", "end_stone",
    "short_grass", "fern", "dead_bush", "bush", "short_dry_grass", "tall_dry_grass", "dandelion", "poppy", "blue_orchid", "allium", "azure_bluet",
    "red_tulip", "orange_tulip", "white_tulip", "pink_tulip", "oxeye_daisy", "cornflower", "lily_of_the_valley", "snow",
)

Turn = tuple[float, float, float, float]  # a turn as the game writes it: x, y, z, w


def _about(axis: tuple[float, float, float], degrees: float) -> Turn:
    """A turn of `degrees` around an axis of a display (x its left, y up, z ahead)."""
    half = math.radians(degrees) / 2
    length = math.sqrt(sum(value * value for value in axis)) or 1.0
    return (axis[0] / length * math.sin(half), axis[1] / length * math.sin(half), axis[2] / length * math.sin(half), math.cos(half))


def _times(a: Turn, b: Turn) -> Turn:
    """The turn `b`, then the turn `a`."""
    ax, ay, az, aw = a
    bx, by, bz, bw = b
    return (aw * bx + ax * bw + ay * bz - az * by, aw * by - ax * bz + ay * bw + az * bx, aw * bz + ax * by - ay * bx + az * bw, aw * bw - ax * bx - ay * by - az * bz)


def turned(turn: Turn, point: tuple[float, float, float]) -> tuple[float, float, float]:
    """A point of a display after a turn of it."""
    x, y, z, w = turn
    px, py, pz = point
    # v + 2 w (q x v) + 2 q x (q x v)
    cx, cy, cz = y * pz - z * py, z * px - x * pz, x * py - y * px
    dx, dy, dz = y * cz - z * cy, z * cx - x * cz, x * cy - y * cx
    return (px + 2 * (w * cx + dx), py + 2 * (w * cy + dy), pz + 2 * (w * cz + dz))


class Column(NamedTuple):
    """A column of blocks of a crater or of a trench: where (blocks to the left of the blow
    and ahead of it, as the heap is turned), how its block of the ground rises (`lift`
    blocks, 0: it stays, the flat middle of a hollow crater; `turn`: how it tilts), and the
    look of a block that stands on the ground there instead (`chip`, 0 to CHIP_STAGES - 1)."""

    x: int
    z: int
    lift: float
    turn: Turn
    chip: int


class Piece(NamedTuple):
    """A piece of the struck block a blow throws up: how large (blocks), where it is at the
    top of its flight and where it lands (blocks to the left, up, ahead of the struck block's
    top), and how it is turned at each."""

    size: float
    top: tuple[float, float, float]
    top_turn: Turn
    land: tuple[float, float, float]
    land_turn: Turn


def _share_risen(radius: int, share: float) -> float:
    """The share of the blocks that rise at `share` of the way from the middle to the rim: all
    of a small crater and of the inner half of a large one, fewer and fewer towards the rim
    of a large one (each is an entity; and a ragged rim reads better than a disc)."""
    if radius <= 2 or share <= 0.45:
        return 1.0
    rim = max(0.16, 1.9 / radius)
    return 1.0 - (1.0 - rim) * min(1.0, (share - 0.45) / 0.55) ** 0.8


def _lift(radius: int, share: float) -> float:
    """Blocks the ground rises at `share` of the way to the rim: a small crater is a heap,
    highest in the middle; a large one a ring, low in the middle, highest past half way."""
    if radius <= 2:
        return 0.34 - 0.14 * share
    return 0.14 + min(0.62, 0.22 + 0.06 * radius) * math.sin(math.pi * min(share, 1.0) ** 1.3)


def crater_columns(radius: int, hollow: int = 0, variant: int = 0) -> list[Column]:
    """The columns of a crater `radius` blocks across half of it, from the middle out. Each
    block of the ground rises and tilts, its far side up, as if the blow had pushed the
    ground down in the middle; within `hollow` blocks of the middle the ground stays flat (a
    floor that something lies on). `variant`: one of VARIANTS heaps of the same crater."""
    if not 1 <= radius <= MAX_CRATER:
        raise ValueError(f"a crater is 1 to {MAX_CRATER} blocks across half of it, not {radius}")
    if not 0 <= hollow < radius:
        raise ValueError(f"the flat middle of a crater of {radius} is 0 to {radius - 1} blocks across half of it, not {hollow}")
    if not 0 <= variant < VARIANTS:
        raise ValueError(f"a crater has the heaps 0 to {VARIANTS - 1}, not {variant}")
    rng = random.Random(f"crater {radius} {hollow} {variant}")
    columns = []
    for x in range(-radius, radius + 1):
        for z in range(-radius, radius + 1):
            distance = math.hypot(x, z)
            if distance > radius + 0.3:
                continue
            share = min(distance / radius, 1.0)
            # the same draws for every block, whatever becomes of it: a heap does not change with the rules
            kept, height, lean, twist, roll, heading = (rng.random() for _ in range(6))
            chip = max(1, round((1.0 - share) * (CHIP_STAGES - 1)))
            if (hollow and distance <= hollow) or kept > _share_risen(radius, share):
                columns.append(Column(x, z, 0.0, (0.0, 0.0, 0.0, 1.0), chip))
                continue
            lift = max(0.08, _lift(radius, share) + (height - 0.5) * 0.16)
            if distance:
                # around the line across the way out: the far side of the block goes up
                tilt = _about((-z / distance, 0.0, x / distance), 10.0 + 22.0 * share + (lean - 0.5) * 16.0)
                tilt = _times(tilt, _about((x / distance, 0.0, z / distance), (roll - 0.5) * 20.0))
            else:
                tilt = _about((math.cos(heading * math.tau), 0.0, math.sin(heading * math.tau)), 4.0 + lean * 8.0)
            columns.append(Column(x, z, round(lift, 3), tuple(round(value, 4) for value in _times(tilt, _about((0.0, 1.0, 0.0), (twist - 0.5) * 28.0))), chip))
    return sorted(columns, key=lambda column: (math.hypot(column.x, column.z), column.x, column.z))


def trench_columns(length: int, variant: int = 0) -> list[Column]:
    """The columns of a trench `length` blocks long ahead of the blow: a furrow one block
    wide whose blocks are thrown to one side or the other, with a block more to a side here
    and there, leaning away from the furrow."""
    if not 1 <= length <= MAX_TRENCH:
        raise ValueError(f"a trench is 1 to {MAX_TRENCH} blocks long, not {length}")
    if not 0 <= variant < VARIANTS:
        raise ValueError(f"a trench has the heaps 0 to {VARIANTS - 1}, not {variant}")
    rng = random.Random(f"trench {length} {variant}")
    columns = []
    for ahead in range(1, length + 1):
        height, lean, twist, pitch, beside, side_height, side_lean = (rng.random() for _ in range(7))
        way = 1 if (ahead + variant) % 2 else -1
        tilt = _times(_about((0.0, 0.0, 1.0), way * (14.0 + lean * 16.0)), _about((1.0, 0.0, 0.0), (pitch - 0.5) * 20.0))
        columns.append(Column(0, ahead, round(0.26 + height * 0.26, 3), tuple(round(value, 4) for value in _times(tilt, _about((0.0, 1.0, 0.0), (twist - 0.5) * 24.0))), CHIP_STAGES - 3))
        if beside < 0.4:
            side = 1 if beside < 0.2 else -1
            # the side of it away from the furrow goes up (x is the left of the trench)
            columns.append(Column(side, ahead, round(0.1 + side_height * 0.14, 3), tuple(round(value, 4) for value in _about((0.0, 0.0, 1.0), side * (14.0 + side_lean * 14.0))), CHIP_STAGES - 5))
    return columns


def rubble(power: int, variant: int = 0) -> list[Piece]:
    """The pieces of the struck block a blow of that power throws up: all around, each to the
    top of its flight and down to the ground, turning; the stronger the blow, the more of
    them, the higher and the farther."""
    if power not in POWERS:
        raise ValueError(f"rubble: power {power!r} is not one of {POWERS}")
    if not 0 <= variant < VARIANTS:
        raise ValueError(f"rubble has the heaps 0 to {VARIANTS - 1}, not {variant}")
    rng = random.Random(f"rubble {power} {variant}")
    count = RUBBLE[power]
    pieces = []
    for index in range(count):
        heading = (index + rng.random()) / count * math.tau
        reach = (1.0 + rng.random() * 1.2) * (0.7 + 0.35 * power)
        height = 0.8 + rng.random() * 0.9 + 0.3 * power
        size = 0.2 + rng.random() * 0.18
        axis = (rng.random() - 0.5, rng.random() - 0.5, rng.random() - 0.5)
        spin = 60.0 + rng.random() * 120.0
        way = (math.sin(heading), math.cos(heading))
        pieces.append(Piece(
            round(size, 3),
            tuple(round(value, 3) for value in (way[0] * reach * 0.55, height, way[1] * reach * 0.55)), tuple(round(value, 4) for value in _about(axis, spin)),
            tuple(round(value, 3) for value in (way[0] * reach, size * 0.3, way[1] * reach)), tuple(round(value, 4) for value in _about(axis, 2 * spin)),
        ))
    return pieces


# ------------------------------------------------------------------ the displays
# The copy of a block is an item display on the top of its block (in the free block over it,
# so that it is lit as the top of the ground is), holding the block's item: drawn as the
# block, around the point half a block under the display when nothing moves it.
UPRIGHT: Turn = (0.0, 0.0, 0.0, 1.0)


def _transformation(place: tuple[float, float, float], turn: Turn, size: float) -> dict[str, Any]:
    return {
        "translation": [Float(round(value, 4)) for value in place],
        "left_rotation": [Float(round(value, 4)) for value in turn],
        "scale": [Float(round(size, 4))] * 3,
        "right_rotation": [Float(0), Float(0), Float(0), Float(1)],
    }


def _move(place: tuple[float, float, float], turn: Turn, size: float, ticks: int) -> dict[str, Any]:
    """What a display takes to go somewhere smoothly in `ticks` ticks."""
    return {"transformation": _transformation(place, turn, size), "interpolation_duration": Int(ticks), "start_interpolation": Int(0)}


def rest_data() -> dict[str, Any]:
    """The copy of a block of the ground before it rises: sunk SUNK into its block, unseen."""
    return {"transformation": _transformation((0.0, -0.5 - SUNK, 0.0), UPRIGHT, SUNK_SIZE)}


def heave_data(column: Column) -> dict[str, Any]:
    """What the copy of the block of a column remembers (the custom data of its item): `to`,
    where it rises to from its second tick."""
    return {"to": _move((0.0, column.lift - 0.5, 0.0), column.turn, 1.0, RISE_TICKS)}


def sink_data() -> dict[str, Any]:
    """The copy of a block sinks back into its block."""
    return _move((0.0, -0.5 - SUNK, 0.0), UPRIGHT, SUNK_SIZE, SINK_TICKS)


def piece_start(piece: Piece) -> dict[str, Any]:
    """A piece thrown up, on its first tick: on the struck block."""
    return _transformation((0.0, piece.size / 2, 0.0), UPRIGHT, piece.size)


def piece_data(piece: Piece) -> dict[str, Any]:
    """What a piece remembers: `to`, the top of its flight, and `down`, where it lands,
    half its size."""
    return {"to": _move(piece.top, piece.top_turn, piece.size, RUBBLE_UP), "down": _move(piece.land, piece.land_turn, piece.size / 2, RUBBLE_DOWN)}


CHIP_BESIDE = 0.75  # blocks from the middle of a block its cracks stand at, in the free block at a side of it


def chip_data(beside: bool) -> dict[str, Any]:
    """The cracks of a chipped block: an item display in the free block over it, or (`beside`)
    in the free block at a side of it, turned to it; either way it is lit as that side."""
    place = (0.0, 0.0, CHIP_BESIDE) if beside else (0.0, -0.5, 0.0)
    return {
        "item": {"id": "minecraft:stick", "count": 1, "components": {"minecraft:item_model": CHIP_ITEM, "minecraft:custom_model_data": {"floats": [Float(0)]}}},
        "transformation": _transformation(place, UPRIGHT, CHIP_SIZE),
    }


# ------------------------------------------------------------------ one blow
class Impact(NamedTuple):
    """What a blow asks for (weapons:impact/hit/<n>)."""

    kind: str
    power: int
    crater: int  # blocks across half the crater; 0: none
    hollow: int  # blocks across half its flat middle
    trench: int  # blocks of the trench ahead; 0: none
    shake: int  # hundredths of a degree; 0: none
    reach: int  # blocks the shake reaches


def impact_of(kind: str, power: int = 1, crater: int | None = None, trench: int = 0, shake: int | None = None, hollow: int = 0) -> Impact:
    """The blow of a kind and a power. `crater`, `shake`: instead of what the kind and the
    power give (CRATER, SHAKE); 0 for none. `hollow`: blocks across half the middle of the
    crater that stays flat. `trench`: blocks of ground thrown up along the line ahead of the
    command."""
    if kind not in KINDS:
        raise ValueError(f"impact: kind {kind!r} is not one of {KINDS}")
    if power not in POWERS:
        raise ValueError(f"impact {kind!r}: power {power!r} is not one of {POWERS}")
    if crater is None:
        crater = CRATER.get(kind, {}).get(power, 0)
    if shake is None:
        shake = SHAKE[power]
    if crater:
        crater_columns(crater, hollow)
    elif hollow:
        raise ValueError(f"impact {kind!r}: a flat middle of {hollow} without a crater")
    if trench:
        trench_columns(trench)
    return Impact(kind, power, crater, hollow, trench, shake, SHAKE_REACH[power])


def reached_craters(crater: int, hollow: int, least: int, most: int) -> list[tuple[int | None, int | None, int, int]]:
    """The craters of a blow of an ability whose crater is as wide as the Spell Range of who
    casts makes it (module weapons:impact impact, reach): for each span of percents from
    `least` to `most` (the bounds of Spell Range), (first percent, last percent, crater, flat
    middle), each that many percent of `crater` and `hollow` rounded (a crater 1 to
    MAX_CRATER blocks across half of it, its middle smaller). The first span has no first
    percent and the last no last one (None): any range below or above is one of them."""
    spans: list[tuple[int | None, int | None, int, int]] = []
    for percent in range(least, most + 1):
        wide = min(MAX_CRATER, max(1, math.floor(crater * percent / 100 + 0.5)))
        flat = min(wide - 1, math.floor(hollow * percent / 100 + 0.5))
        if spans and spans[-1][2:] == (wide, flat):
            spans[-1] = (spans[-1][0], percent, wide, flat)
        else:
            spans.append((percent, percent, wide, flat))
    spans[0] = (None, *spans[0][1:])
    spans[-1] = (spans[-1][0], None, *spans[-1][2:])
    return spans


