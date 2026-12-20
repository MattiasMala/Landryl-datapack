"""Abilities of the skill trees (weapons:ability/*, docs/spells).

An ability is a node of kind "ability" of a skill tree (definitions/tree_<category>.bolt) made
to act: weapons:ability/<category>/<key> casts it (the player needs the node and a weapon of
the category in the hand), weapons:ability/<category>/<key>/test casts it without the node
(the test panel, weapons:ability/list). The keys cast what the player equipped with G (the
loadout, weapons:loadout/*): left click, Q and F the three abilities of the slots, Shift held
ULTIMATE_HOLD ticks the ultimate in use (weapons:ability/key/*).
What each one does is in src/data/weapons/function/ability/<category>.mcfunction; the parts
they share (things left in the world, marks on enemies, timers, projectiles, pushes) are in
the module weapons:abilities and in src/data/weapons/function/ability/.

This file has what the build, the skill trees and the checks share:
- `ABILITIES`: the abilities that are made (the tooltip of the others says they are not).
- `IMPULSES`: the pushes an ability gives the player (enchantment weapons:motion).
- `ABILITY_OBJECTIVES`: the scoreboards of the shared parts.
"""

import math
from typing import Any, NamedTuple

__all__ = [
    "ABILITIES", "ULTIMATES", "CAST_BUFFER", "CHANNEL_DEBOUNCE", "CHANNEL_REPEAT", "CHANNEL_RELEASE", "SELF_IS_ALLY", "ABILITY_OBJECTIVES", "Impulse", "IMPULSES", "MOTION_ENCHANTMENT",
    "WET_PREDICATE", "impulse_number", "motion_enchantment", "panel_text", "PRESETS", "PITCH_BAND", "PITCH_BANDS", "LIFT",
    "travel", "ahead_for", "pitch_band", "COOLDOWN_BY_COST", "ability_cooldown", "SUPER_FULL", "SUPER_PER_TICK", "SUPER_PER_HIT",
    "MANA_ABILITIES", "MANA_BY_COST", "RECAST", "recast_objective", "ability_mana", "MANA", "MANA_MAX", "MANA_UNIT", "MANA_BASE", "MANA_REGEN", "MANA_REGEN_TICKS",
    "MANA_STEAL_TICKS", "SPELL_COST_LEAST", "MANA_SHORT", "mana_short_objective", "cost_lines",
    "style_nodes", "scatter", "SLOT_KEYS", "ULTIMATE_HOLD", "LOADOUT", "slot_objective", "ability_number", "loadout_value",
    "LOADOUT_OPEN", "LOADOUT_SLOT", "LOADOUT_EMPTY", "LOADOUT_ABILITY", "LOADOUT_ULTIMATE", "LOADOUT_PICKED", "LOADOUT_CATEGORY", "LEFT_CLICK_FUNCTION",
    "CHARGING", "CHARGE_CIRCLE", "CHARGE_ORB", "CHARGE_RING", "CHARGE_RINGS", "CHARGE_SPARK", "CHARGE_SPARK_TICKS", "CHARGE_SOUNDS", "charge_places",
    "FLICKER_EVERY", "FLICKER_LIFE", "FLICKER_PLACES", "FLICKER_TURN", "FLICKER_SHARES", "FLICKER_GROW", "FLICKER_RISE",
    "FLICKER_HALVES", "FLICKER_OUT", "FLICKER_SIZES", "FLICKER_HEIGHTS", "FLICKER_TALL",
    "SPELL_COOLDOWN_LEAST", "SPELL_RANGE_LEAST", "SPELL_RANGE_MOST", "SPELL_DURATION_LEAST", "SPELL_EFFICIENCY_LEAST", "SPELL_EFFICIENCY_MOST",
    "SHIELD_LEAST", "boosted",
]

# the abilities that are made, by the key of their node (definitions/tree_<category>.bolt):
# each has its weapons:ability/<category>/<key>/start (weapons:abilities make_abilities checks it)
ABILITIES: dict[str, tuple[str, ...]] = {
    "acies": ("puncture", "whirling_blades", "eviscerate", "blade_flurry", "riposte", "fan_of_knives", "shadowstep", "shadow_double", "umbral_blades"),
    "gladius": ("mortal_strike", "sweeping_edge", "sunder", "judgment", "consecration", "divine_storm", "wind_slash", "dash_strike", "rising_cut"),
    "gravis": ("leap_slam", "bloodthirst", "intimidating_cry", "bull_rush", "brace", "challenge", "fissure", "ancestral_totem", "thunderclap"),
    "hasta": ("harpoon", "wildfire_trap", "spearfield", "reap", "death_grip", "soul_rend", "riptide", "whirlpool", "storm_lance"),
    "telum": ("piercing_shot", "sniper_s_mark", "barrage", "call_wolf", "hawk_strike", "kill_command", "explosive_arrow", "ballista", "blast_mine"),
    "focus": ("fireball", "flame_wall", "incinerate", "arcane_missiles", "blink", "arcane_orb", "smite", "sanctuary", "divine_ire"),
}
# the ultimates that are made, the same way (ultimate() of the module weapons:abilities)
ULTIMATES: dict[str, tuple[str, ...]] = {
    "acies": ("death_sentence", "killing_spree", "nightfall"),
    "gladius": ("bladestorm", "avenging_wrath", "hundred_cuts"),
    "gravis": ("berserk", "unbreakable", "cataclysm"),
    "hasta": ("skewer", "army_of_the_dead", "tidal_wave"),
    "telum": ("snipe", "stampede", "blast_rain"),
    "focus": ("meteor", "arcane_surge", "divine_hymn"),
}

CAST_BUFFER = 10  # ticks an ability asked for during an attack waits for the attack to end
# An ability "to hold" (a channel) goes on until it is let go, or its limit (module
# weapons:abilities channel). An ultimate, cast with Shift, goes on while Shift stays held. The
# left click, Q and F only say when they are pressed: an ability cast with one goes on by
# itself, and that key pressed again lets it go. Q and F held down repeat as every key of the
# keyboard does (an event every tick or two, after a wait): then letting the key go lets it go.
CHANNEL_DEBOUNCE = 4  # ticks after its start in which more presses of its key do nothing (a double click)
CHANNEL_REPEAT = 3  # two events of a key no more than this many ticks apart: the key is held down
CHANNEL_RELEASE = 5  # ticks without an event after which a key that was held down counts as let go
# "Allies" in the text of an ability: the other players and the pets, summons and images of
# every player (tag weapons.companion). True: the player who casts it too (then the heals of an
# ability reach its caster). Not decided.
SELF_IS_ALLY = False

# Cooldown of an ability that costs no mana, in ticks, by the cost of its node (Proposed, to
# tune): it starts when the ability does, and an ability cast with its node (not from the test
# panel) waits for it. An ability that costs mana has no cooldown at all (ability_cooldown).
COOLDOWN_BY_COST = {4: 160, 5: 240, 6: 320}

# Mana (docs/spells "Mana"). The designer (Decided): an ability has a cooldown or a mana cost,
# never both; an ultimate costs no mana, only its super. Which ones cost mana was left to
# choose. Chosen (Proposed): magic costs mana, a technique of the weapon does not. An ability
# costs mana when what it does is conjured (light, shadow, souls, water, lightning, fire, the
# arcane, a totem); a blow, a cut, a shot, a throw, a dash or a guard made with the weapon and
# the body, a gadget (a trap, a mine, a ballista), a shout and an order to an animal wait for
# their cooldown instead.
MANA_ABILITIES: dict[str, tuple[str, ...]] = {
    "acies": ("shadowstep", "shadow_double", "umbral_blades"),
    "gladius": ("judgment", "consecration", "divine_storm", "wind_slash"),
    "gravis": ("ancestral_totem", "thunderclap"),
    "hasta": ("reap", "death_grip", "soul_rend", "whirlpool", "storm_lance"),
    "telum": (),
    "focus": ("fireball", "flame_wall", "incinerate", "arcane_missiles", "blink", "arcane_orb", "smite", "sanctuary", "divine_ire"),
}
MANA_BY_COST = {4: 20, 5: 30, 6: 40}  # the mana such an ability costs, by the cost of its node
# The guard of an ability that costs mana (it has no cooldown): asked for again within this
# many ticks of its own last start it does nothing, silently (no message, nothing spent). A
# held Q or F repeats like a typed letter, so without it a key held a moment too long would
# cast until the mana is gone; with it a held key casts once a second. It is not a cooldown:
# nothing shows it, the sub effect Spell Cooldown does not touch it, and an ability that found
# nothing to act on and gave its mana back still waits for it (Proposed, to tune).
RECAST = 20
MANA = "weapons.mana"  # on a player: their mana, in MANA_UNITths of a point
MANA_MAX = "weapons.mana_max"  # on a player: the most mana they hold, in points
MANA_UNIT = 1000
MANA_BASE = (100, 200)  # the mana of a player at level 1 and at the highest level, linear between (the designer)
# Points of mana a player gets back every MANA_REGEN_TICKS, before the sub effect Mana Regen
# (Proposed, to tune): 2.4 a second, 2.4% of the base pool of level 1; the examples looked at
# are Path of Exile (1.8% of the pool a second) and Path of Exile 2 (4%).
MANA_REGEN = 12
MANA_REGEN_TICKS = 100  # the 5 s of "Mana Regen /5s"
MANA_STEAL_TICKS = 60  # the 3 s of "Mana Steal /3s"
SPELL_COST_LEAST = 30  # percent of its mana an ability still costs at least, whatever the sub effect Spell Cost (its cap of -70%)
# On a player, for each slot of the loadout (1 to 3): 1 while the ability in that slot, for
# the weapon in the hand, costs more mana than the player has, after everything that changes
# its cost; 0 when it can be paid, costs none, or the slot is empty. The HUD reads it.
MANA_SHORT = "weapons.mana_short"


def mana_short_objective(slot: int) -> str:
    """The objective of MANA_SHORT for a slot of the loadout (1 to 3)."""
    return f"{MANA_SHORT}.{slot}"


def recast_objective(category: str, key: str) -> str:
    """The guard of an ability that costs mana, on a player: the ticks of RECAST left in which
    asking for it again does nothing."""
    return f"weapons.rc.{category}.{key}"


def ability_mana(category: str, key: str, cost: int) -> int:
    """The mana an ability costs before the sub effect Spell Cost, 0: none (`cost`: the cost
    of its node in skill points)."""
    return MANA_BY_COST[cost] if key in MANA_ABILITIES[category] else 0


def ability_cooldown(category: str, key: str, cost: int) -> int:
    """The cooldown of an ability, in ticks (`cost`: the cost of its node in skill points).
    An ability that costs mana has none: 0, and its cooldown score is never set."""
    if key in MANA_ABILITIES[category]:
        return 0
    return COOLDOWN_BY_COST[cost]


def cost_lines(category: str, key: str, cost: int) -> list[dict[str, Any]]:
    """What casting an ability costs, for its hover texts (the skill tree, the loadout, the
    test panel): its mana, or its cooldown in seconds, never both. Not for an ultimate: it
    costs the super, never mana, and has no cooldown."""
    mana = ability_mana(category, key, cost)
    if mana:
        return [{"text": f"\nMana: {mana}", "color": "aqua"}]
    return [{"text": f"\nCooldown: {ability_cooldown(category, key, cost) / 20:g} s", "color": "dark_aqua"}]


# The sub effect Spell Cooldown (%, negative is good) changes the cooldown an ability starts:
# by its global cap (docs/sub-effects), this many percent of the cooldown are left at least.
SPELL_COOLDOWN_LEAST = 30
# The sub effect Spell Range (%) changes how far an ability reaches: the flight of its
# projectiles, how far it is aimed, how far around a point it hits (module weapons:abilities
# shot, look, around). Between these percents of what is written (Proposed, to tune).
SPELL_RANGE_LEAST = 50
SPELL_RANGE_MOST = 200
# The sub effect Spell Duration (%) changes how long the things an ability leaves stay (module
# weapons:abilities kind, lasting), and the time of Hawk Strike's harrying, of Blast Rain and of
# Umbral Blades (lasting()). This many percent of what is written at least, no most (Proposed).
SPELL_DURATION_LEAST = 50
# The sub effect Spell Efficiency (%) changes what is not damage in an ability (Proposed, to
# tune): the heals it gives, to its player or to allies, how hard it pushes or drags the
# enemies (module weapons:abilities efficiency; the `efficient` heals, pushes and drags of the
# files of the abilities), and its boosts and shields (damage dealt or taken for a while:
# boost()): what a boost adds or a shield takes away × the efficiency, a shield leaving
# SHIELD_LEAST thousandths of a hit at least. Between these percents of what is written.
SPELL_EFFICIENCY_LEAST = 50
SPELL_EFFICIENCY_MOST = 200
SHIELD_LEAST = 100


def boosted(thousandths: int, efficiency: int) -> int:
    """weapons:ability/efficiency/boost: a boost or a shield (thousandths of a hit) of a player
    of that efficiency (percent, already within its bounds)."""
    return max(SHIELD_LEAST, 1000 + (thousandths - 1000) * efficiency // 100)


# The super (Proposed, to tune): the ultimate in use is cast when the super is full, and empties
# it. It fills by SUPER_PER_TICK every tick, and by SUPER_PER_HIT for each hit of 100% (an
# attack or an ability of the player, in proportion to its factor) that hurts an enemy — both
# only while the player holds a weapon of the pack whose category has an ultimate in use (the
# designer, Decided: the super does not charge when there is nothing to fill); otherwise it
# keeps what it holds and does not move (weapons:ability/super/filling).
SUPER_FULL = 100000
SUPER_PER_TICK = 21  # alone: full in about 4 minutes
SUPER_PER_HIT = 600  # a hit of 100%: 0.6% of the super

# The loadout (G, weapons:loadout/*): three slots of abilities for each category, each any
# unlocked ability of its tree, cast by these keys with a weapon of the category; the ultimate
# in use is cast by holding Shift for more than a second. An ability put into a slot starts
# with no energy (its whole cooldown), and so does every ability of a weapon taken in hand
# after one of another category; an ability that costs mana has no cooldown to start and is
# ready at once (the mana is the player's, not the weapon's). Another ultimate in use starts
# the super from empty.
SLOT_KEYS = ("Left click", "Q", "F")
ULTIMATE_HOLD = 21  # ticks of Shift held (more than a second)
# The charge of an ultimate (weapons:ability/charge/*; Proposed, to tune): what is seen and heard
# around a player who holds Shift with the ultimate in use ready to be cast, from the first tick
# of the hold until it is cast or Shift is let go. Effects on item displays that follow the
# player (landryl/vfx.py), in the palette of the ultimate (ultimate() of the module weapons:abilities):
#   a circle drawn on the ground under the player, turning and growing, whole when the ultimate is cast
#   an orb that grows over their head
#   rings that close in on them along the ground, each with a sound higher than the one before
#   sparks that rise around them, more and more
CHARGING = "weapons.charging"  # the tag of those displays, and the scoreboard of the player: the charge that is shown (1 + the place of its palette), 0: none
CHARGE_CIRCLE = 4.5  # blocks across the circle when it is whole
CHARGE_ORB = (0.9, 2.45)  # blocks across the orb at the end, blocks over the feet of the player
CHARGE_RING = 6.5  # blocks across a ring when it starts to close in
CHARGE_RINGS = ((1, 0.7), (8, 1.0), (15, 1.4))  # (tick of the hold, pitch of its sound) of each ring
CHARGE_SPARK = (0.45, 1.0, 0.3, 1.5)  # a spark: blocks across, blocks from the player, blocks over their feet where it starts, blocks it rises
CHARGE_SPARK_TICKS = (3, 6, 9, 11, 13, 15, 16, 17, 18, 19)  # ticks of the hold at which a spark starts to rise, each from the next place around the player
# sounds of the game (name, volume, pitch): when the charge starts, with each ring (its pitch: CHARGE_RINGS), when Shift is let go too soon
CHARGE_SOUNDS = {"start": ("block.beacon.activate", 0.6, 1.3), "ring": ("block.respawn_anchor.charge", 0.8, 1.0), "let_go": ("block.beacon.deactivate", 0.5, 1.5)}


def charge_places(count: int = 6) -> list[tuple[float, float]]:
    """Blocks to the left and ahead of the player of the places the sparks of a charge rise
    from, in turn: around the player, each far from the one before."""
    places = []
    for place in range(count):
        angle = math.radians(137.5 * place)
        places.append((round(CHARGE_SPARK[1] * math.sin(angle), 2), round(CHARGE_SPARK[1] * math.cos(angle), 2)))
    return places


# The look of a burning enemy (the mark of Flame Wall and of Wildfire, hits of the pack: the
# game draws its own flames only on what burns with its own fire). The designer: an effect
# around its body, not in the way, that tells it is in flames. How (Proposed, every number to
# tune; weapons:ability/focus/flame_wall/flicker): small flames on its body, one every
# FLICKER_EVERY ticks. Each stands just outside the body, on a side and at a height of its
# own, flares, thins as it rises and is gone after FLICKER_LIFE ticks; none is made in the
# last FLICKER_LIFE ticks of a burn, so the flames go out with it.
FLICKER_EVERY = 3
FLICKER_LIFE = 12  # the six frames of the sprite flame, two ticks each
FLICKER_PLACES = 16  # flames before the places come again
FLICKER_TURN = 137.5  # degrees around the enemy from a flame to the next: the flames seen together stand on different sides
FLICKER_SHARES = (0.05, 0.45, 0.78, 0.25, 0.62)  # of the enemy's height: where the foot of each flame in turn is
FLICKER_GROW = 1.8  # times its last size a flame is when it appears
FLICKER_RISE = 0.3  # blocks it rises in its life
# The body of an enemy is found by asking the game what its box touches. Half its width: wider
# than each step of FLICKER_HALVES, its flames stand at the next distance of FLICKER_OUT from
# its middle (just outside the box) and have the next size of FLICKER_SIZES (blocks across at
# the end of their life; a flame is half again as tall as wide)
FLICKER_HALVES = (0.25, 0.4, 0.6, 0.85, 1.2)
FLICKER_OUT = (0.3, 0.45, 0.65, 0.9, 1.25, 1.6)
FLICKER_SIZES = (0.16, 0.2, 0.24, 0.28, 0.34, 0.42)
# its height: taller than each step of FLICKER_HEIGHTS, it counts as tall as that step (the
# next of FLICKER_TALL; the first is for an enemy lower than every step), so no flame starts
# above its head
FLICKER_HEIGHTS = (0.4, 0.8, 1.2, 1.6, 2.0, 2.5, 3.0)
FLICKER_TALL = (0.25, *FLICKER_HEIGHTS)


LEFT_CLICK_FUNCTION = "weapons:ability/key/left"  # run by the enchantment weapons:motion at each left click
LOADOUT = "weapons.loadout"  # the trigger of the clicks in the loadout dialogs
# a click sets weapons.loadout to (the category's number in landryl/combat.py ATTACKS) × 1000 +
# one of these codes; 1 alone opens the loadout of the held weapon
LOADOUT_OPEN = 0  # the loadout of the category, nothing chosen
LOADOUT_SLOT = 10  # + slot: 1-3 the slots of the abilities, 4 the ultimate's
LOADOUT_EMPTY = 20  # the button that empties the slot chosen
LOADOUT_ABILITY = 100  # + ability number
LOADOUT_ULTIMATE = 500  # + style (1-3): the ultimate of that style
# what the player chose with the first click (a slot, an ability or an ultimate): the value of
# that click, 0 for nothing; the second click says where it goes
LOADOUT_PICKED = "weapons.picked"
# the category of the last weapon held (its number in ATTACKS): one of another category in the
# hand starts every ability of its own anew (their whole cooldowns)
LOADOUT_CATEGORY = "weapons.last_category"


def slot_objective(category: str, slot: int) -> str:
    """The ability in a slot (1-3) of the loadout of a category: its ability_number, 0 for none."""
    return f"weapons.slot.{category}.{slot}"


def ability_number(category: str, key: str) -> int:
    """The number of an ability of a category (1-9): its place in ABILITIES."""
    return ABILITIES[category].index(key) + 1


def loadout_value(attack: int, code: int) -> int:
    """The weapons.loadout value of a click in the loadout of the category numbered `attack`."""
    return attack * 1000 + code


# predicate weapons:wet: a player in water, or under the open sky while it rains (Riptide)
WET_PREDICATE: dict[str, Any] = {"condition": "minecraft:any_of", "terms": [
    {"condition": "minecraft:entity_properties", "entity": "this", "predicate": {"flags": {"is_in_water": True}}},
    {"condition": "minecraft:all_of", "terms": [
        {"condition": "minecraft:weather_check", "raining": True},
        {"condition": "minecraft:location_check", "predicate": {"can_see_sky": True}},
    ]},
]}

ABILITY_OBJECTIVES = [
    "weapons.cast", "weapons.cast_t",  # the ability waiting for an attack to end, the ticks it still waits
    "weapons.cast_real",  # 1: it was cast with the node (a cooldown it waits for, the super it spends), 0: from the test panel
    "weapons.casting",  # the ability or ultimate that started last (its number; weapons:ability/refund)
    "weapons.super",  # the super, 0 to SUPER_FULL
    "weapons.cast_key",  # the key that asked for the ability that waits or starts (0 none, 1-3 the slots, 4 Shift)
    "weapons.channel", "weapons.channel_t",  # the ability that goes on (a channel), its ticks
    # what keeps it up: the key that cast it, the ticks since the last event of that key, the
    # ticks since a press of it that may let it go (0: none), 1 when the key is held down
    "weapons.channel_key", "weapons.channel_gap", "weapons.channel_tap", "weapons.channel_held",
    "weapons.impulse",  # the push the player gets this tick (IMPULSES; enchantment weapons:motion)
    "weapons.launch",  # the push the player gets on the next tick (weapons:ability/launch)
    # a thing an ability left in the world (tag weapons.thing): its kind, the weapons.pid of its
    # owner, its age and its life in ticks, two values and an entity (weapons.eid) of its own
    "weapons.t.kind", "weapons.t.owner", "weapons.t.age", "weapons.t.life", "weapons.t.a", "weapons.t.b", "weapons.t.target",
    "weapons.msteal_t",  # ticks before the Mana Steal of the player can give again (weapons:ability/mana/steal)
    "weapons.sneak_t",  # the ticks Shift has been held with a weapon (the ultimate at ULTIMATE_HOLD; -1: used up until let go)
    "weapons.charging",  # the charge of the ultimate shown around the player (CHARGING), 0: none
    # percent the nodes of a skill tree add to the Spell Range of the player (weapons:ability/range):
    # 0 again every tick (weapons:ability/tick), a node adds its share in its each_tick hook
    "weapons.range_more",
    MANA, MANA_MAX,  # the mana of the player and the most they hold
    *(f"{MANA_SHORT}.{slot}" for slot in (1, 2, 3)),  # the slots whose ability cannot be paid
]


def style_nodes(tree: Any, style: int) -> list[Any]:
    """The nodes of a style (0-2) the test panel lists: its three abilities in the order of the
    tree, then its ultimate."""
    abilities = [entry for entry in tree.entries if entry.node.kind == "ability" and entry.style == style]
    ultimates = [entry for entry in tree.entries if entry.node.kind == "ultimate" and entry.style == style]
    return [*abilities, *ultimates]


def panel_text(tree: Any) -> list[Any]:
    """The lines of the test panel of a skill tree (landryl.tree.SkillTree), as text components:
    a title, then the abilities and the ultimate of each style; a click on one casts it without
    the node, the cooldown or the super (weapons:ability/<category>/<key>/test); a last line
    readies every ability and fills the super."""
    lines: list[Any] = [{"text": f"\n{tree.name} abilities ", "color": "gold", "bold": True, "extra": [
        {"text": "(click to cast; for one to hold, press and hold the attack button right after)", "color": "gray", "bold": False}]}]
    for index, style in enumerate(tree.styles):
        line: list[Any] = [{"text": f" {style.name}: ", "color": style.colour}]
        for entry in style_nodes(tree, index):
            ultimate = entry.node.kind == "ultimate"
            key = "hold Shift for more than a second with it in use" if ultimate else "put it into a slot with G: left click, Q or F"
            about = [{"text": entry.node.name, "color": style.colour, "bold": True}, {"text": f"\n{'Ultimate, ' if ultimate else ''}{entry.node.tags}", "color": "dark_aqua"},
                     {"text": f"\n{entry.node.text}", "color": "white"}, {"text": f"\nIn game: {key}", "color": "gray"},
                     {"text": "\nClick to cast (no node, cooldown, mana or super needed)", "color": "yellow"}]
            if not ultimate:
                about[3:3] = cost_lines(tree.category, entry.key, entry.node.cost)
            line.append({"text": f"[{entry.node.name}]", "color": "gold" if ultimate else "white",
                         "click_event": {"action": "run_command", "command": f"/function weapons:ability/{tree.category}/{entry.key}/test"},
                         "hover_event": {"action": "show_text", "value": {"text": "", "extra": about}}})
            line.append({"text": " "})
        lines.append(line)
    lines.append([{"text": " "}, {"text": "[ready everything]", "color": "aqua", "click_event": {"action": "run_command", "command": "/function weapons:ability/ready"},
                                    "hover_event": {"action": "show_text", "value": "Every cooldown over, the super and the mana full"}}])
    return lines


# ------------------------------------------------------------------ pushes
class Impulse(NamedTuple):
    """One push of the enchantment effect minecraft:apply_impulse. direction: in the frame of
    the player's view (x left, y up, z ahead: the game turns it by the look, as ^ ^ ^). scale:
    what is kept of it along the world's x, y, z ((1, 0, 1): level). magnitude: blocks a tick."""

    direction: tuple[float, float, float]
    scale: tuple[float, float, float]
    magnitude: float


# A player cannot be moved smoothly by a command; an enchantment effect can push one. Every
# weapon carries the enchantment weapons:motion, whose tick effects push the player by the
# preset that weapons.impulse names (weapons:ability/launch).
#
# The player moves by the rules of the game on their own screen (LivingEntity.travel): each
# tick the speed is added to the position, then the fall gets GRAVITY faster and loses
# 2%, and the speed along the ground keeps AIR_KEPT of itself in the air, GROUND_KEPT on the
# ground. Which of the two is read before the move: a push given to a player standing on the
# ground loses 45% after its first tick (the pushes before this went about 70% of their
# distance for that). So a launch is two pushes (weapons:ability/launch): LIFT up on the
# first tick, which takes the player off the ground, then on the next tick the push of the
# preset, from the air: the distance no longer depends on standing, running or jumping. Before
# each push a teleport to where the player is clears the speed the game would add it to.
GRAVITY = 0.08
AIR_KEPT = 0.91
GROUND_KEPT = 0.6 * 0.91
LIFT = 0.1
# a level push is the same along the ground whatever the pitch of the player: its preset has a
# variant for each band of PITCH_BAND degrees, aimed for the middle of the band
PITCH_BAND = 15
PITCH_BANDS = tuple(range(-90, 91, PITCH_BAND))


def travel(ahead: float, up: float, lift: float = LIFT) -> tuple[float, int]:
    """Blocks a player goes along flat ground after a launch with no key held: LIFT on tick 0,
    then (ahead, up) on tick 1; and the ticks before they land."""
    y = lift  # tick 0: up by the lift, off the ground
    speed, fall = ahead, up  # tick 1: the push alone, the speed before it cleared
    gone, ticks, on_ground = 0.0, 1, False
    while True:
        kept = GROUND_KEPT if on_ground else AIR_KEPT
        gone += speed
        if not on_ground:
            y += fall
            fall = (fall - GRAVITY) * 0.98
            if y <= 0:
                y, on_ground, fall = 0.0, True, 0.0
                landed = ticks
        speed *= kept
        ticks += 1
        if on_ground and speed < 0.003:
            return gone, landed


def ahead_for(distance: float, up: float) -> float:
    """The push along the ground that carries a player `distance` blocks (travel)."""
    low, high = 0.0, 10.0
    for _ in range(60):
        middle = (low + high) / 2
        low, high = (middle, high) if travel(middle, up)[0] < distance else (low, middle)
    return round((low + high) / 2, 4)


def _level(distance: float, up: float) -> dict[str, list[Impulse]]:
    """Along the ground where the player faces, and up: one variant for each pitch band. The
    view's own axes are turned back to the world's: for a pitch p (down positive), the world's
    level ahead is (0, sin p, cos p) in the view, the world's up (0, cos p, -sin p)."""
    ahead = ahead_for(distance, up)
    variants = {}
    for pitch in PITCH_BANDS:
        p = math.radians(pitch)
        variants[f"{pitch}"] = [Impulse((0.0, round(math.sin(p), 4), round(math.cos(p), 4)), (1, 0, 1), ahead),
                                 Impulse((0.0, round(math.cos(p), 4), round(-math.sin(p), 4)), (0, 1, 0), up)]
    return variants


def _fly(distance: float, up: float) -> dict[str, list[Impulse]]:
    """Where the player looks, up or down too, plus a little up; `distance` looking level."""
    return {"": [Impulse((0, 0, 1), (1, 1, 1), ahead_for(distance, up)), Impulse((0, 1, 0), (0, 1, 0), up)]}


def _back(distance: float, up: float) -> dict[str, list[Impulse]]:
    """Away from where the player faces, level, and up: one variant per pitch band (a wall
    kick pushes the player back off the wall they look at, as _level pushes them forward)."""
    ahead = ahead_for(distance, up)
    variants = {}
    for pitch in PITCH_BANDS:
        p = math.radians(pitch)
        variants[f"{pitch}"] = [Impulse((0.0, round(-math.sin(p), 4), round(-math.cos(p), 4)), (1, 0, 1), ahead),
                                Impulse((0.0, round(math.cos(p), 4), round(-math.sin(p), 4)), (0, 1, 0), up)]
    return variants


# The presets, by name and the distance on flat ground (the text of the node). A level preset
# (name ending in @) has a variant per pitch band, named <name><band> (dash_6@-15): launch()
# picks the one of the player's pitch. The heights are choices to tune.
PRESETS: dict[str, dict[str, list[Impulse]]] = {
    "lift": {"": [Impulse((0, 1, 0), (0, 1, 0), LIFT)]},  # the first tick of every launch
    "dash_6@": _level(6, 0.12),  # Whirling Blades
    "dash_7@": _level(7, 0.12),  # Dash Strike
    "dash_8@": _level(8, 0.12),  # Bull Rush
    "kick_3@": _back(3, 0.42),  # Wall Kick: back off the wall the player faces
    **{f"leap_{blocks}@": _level(blocks, 0.62) for blocks in range(2, 9)},  # Leap Slam: up to 8 blocks, where the player looks
    "fly_10": _fly(10, 0.15),  # Riptide
    "fly_20": _fly(20, 0.15),  # Riptide in water or in the rain
    "pull_5": _fly(5, 0.15),  # Harpoon, by how far the enemy is
    "pull_8": _fly(8, 0.18),
    "pull_12": _fly(12, 0.2),
}
IMPULSES: dict[str, list[Impulse]] = {f"{name}{variant}": pushes for name, variants in PRESETS.items() for variant, pushes in variants.items()}
MOTION_ENCHANTMENT = "weapons:motion"


def impulse_number(name: str) -> int:
    """Value of weapons.impulse for a preset (a level preset: the variant of its first pitch band)."""
    if name.endswith("@"):
        name = f"{name}{PITCH_BANDS[0]}"
    return list(IMPULSES).index(name) + 1


def pitch_band(pitch: float) -> int:
    """The band of a pitch, 0 for the first (as weapons:ability/launch/band works it out)."""
    return (math.floor(pitch) + 90 + PITCH_BAND // 2) // PITCH_BAND


def scatter(count: int, radius: float) -> list[tuple[float, float]]:
    """`count` points (x, z) spread evenly over a disc of `radius` blocks (a sunflower: each
    turned by the golden angle from the last, farther out), rounded to hundredths."""
    golden = math.pi * (3 - math.sqrt(5))
    points = []
    for index in range(count):
        distance = radius * math.sqrt((index + 0.5) / count)
        points.append((round(distance * math.cos(index * golden), 2), round(distance * math.sin(index * golden), 2)))
    return points


def motion_enchantment(item: str) -> dict[str, Any]:
    """The enchantment weapons:motion (data/weapons/enchantment/motion.json), on the base item
    of the weapons: one tick effect per preset, for the player whose weapons.impulse names it;
    at each left click (a stab: the weapons are piercing weapons, landryl/weapon.py) the function
    of the first slot of the loadout."""
    effects = []
    for name, pushes in IMPULSES.items():
        parts = [{"type": "minecraft:apply_impulse", "direction": list(push.direction), "coordinate_scale": list(push.scale),
                  "magnitude": push.magnitude} for push in pushes]
        effects.append({
            "requirements": {"condition": "minecraft:entity_scores", "entity": "this", "scores": {"weapons.impulse": impulse_number(name)}},
            "effect": parts[0] if len(parts) == 1 else {"type": "minecraft:all_of", "effects": parts},
        })
    return {
        "description": {"text": "Motion"},
        "supported_items": item,
        "weight": 1, "max_level": 1, "anvil_cost": 0,
        "min_cost": {"base": 0, "per_level_above_first": 0}, "max_cost": {"base": 0, "per_level_above_first": 0},
        "slots": ["mainhand"],
        "effects": {"minecraft:tick": effects,
                    "minecraft:post_piercing_attack": [{"effect": {"type": "minecraft:run_function", "function": LEFT_CLICK_FUNCTION}}]},
    }
