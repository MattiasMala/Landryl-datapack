"""What the abilities of the skill trees do, played on the model world (tools/game/world.py)
without opening the game: each case casts an ability as a player would from the test panel
(or with the node bought), lets the ticks pass, and compares what happened (who was hit, when
and for how much, what was left in the world, where the player is) with the text of the node.
Also here, as they need what the abilities leave in the world: the moveset changes of the
pets (Pack Volley, Whistling Arrow), the effects shown by the attacks a count brings, the
weight of the blows (the ground they break and put back, the views they shake: landryl/impact.py),
the charge of the ultimate while Shift is held, and the option of the world that keeps the
display entities that are only seen from being made (landryl/vfx.py DISPLAYS).

    uv run --project <beet monorepo> --with jpype1 python tools/check_abilities.py     (or check.bat)
    ... tools/check_abilities.py telum movesets      only those cases

Run it after a build. What is expected is worked out here from the texts of the nodes
(definitions/tree_<category>.bolt), never copied from a run. The numbers the texts do not give
(reaches, waits: choices to tune) are read from the files of the abilities
(src/data/weapons/function/ability/<category>.mcfunction) and of the attacks
(.../move/<category>/attack.mcfunction), the ticks of the moves from landryl/moves.py, so tuning
them does not break a case.
The weapons deal 1000 per damage type with no critical hits (Game), so a hit of an attack is
the plain hit of the weapon (PLAIN) times the factor of its move, and a hit of an ability the
plain hit times the pace of the weapon's attack speed (PACED, landryl/combat.py ability_pace)
times the factor of the ability; a critical hit is 1.5 times that.

The model has no physics and no minds: a push (weapons.impulse, the enchantment
weapons:motion) is checked as a request, an enemy made to turn on something as the hit of no
damage that asks for it, and a case that needs the player to move moves them itself.
"""
import json
import math
import re
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from game.player import ORIGIN, Game, give  # noqa: E402
from game.report import check, near, run  # noqa: E402
from game.world import SIZES, Context, Entity, snbt  # noqa: E402

from landryl.abilities import ABILITIES, CAST_BUFFER, CHANNEL_DEBOUNCE, CHANNEL_RELEASE, CHANNEL_REPEAT, PITCH_BANDS, PRESETS, RECAST, SELF_IS_ALLY, impulse_number, pitch_band, travel  # noqa: E402
from landryl.abilities import SUPER_FULL, SUPER_PER_HIT, SUPER_PER_TICK, ULTIMATES, ability_cooldown  # noqa: E402
from landryl.abilities import COOLDOWN_BY_COST, MANA_ABILITIES, MANA_BASE, MANA_REGEN, MANA_REGEN_TICKS, MANA_UNIT, SPELL_COST_LEAST, ability_mana  # noqa: E402
from landryl.abilities import SPELL_COOLDOWN_LEAST, SPELL_DURATION_LEAST, SPELL_RANGE_MOST  # noqa: E402
from landryl.abilities import LOADOUT, LOADOUT_ABILITY, LOADOUT_EMPTY, LOADOUT_OPEN, LOADOUT_PICKED, LOADOUT_SLOT, LOADOUT_ULTIMATE, ULTIMATE_HOLD, ability_number, loadout_value, slot_objective  # noqa: E402
from landryl.palette import PALETTES, STYLE_PALETTES  # noqa: E402
from landryl.abilities import CHARGE_RINGS, CHARGE_SPARK_TICKS, CHARGING  # noqa: E402
from landryl.abilities import FLICKER_EVERY, FLICKER_LIFE  # noqa: E402
from landryl.hud import BAR_BITS, BAR_LEFT, BAR_LENGTH, FILL_STEPS, FRAME_STARTS, HUD_WIDTH, LINE_BITS, LINE_X, READY, SUPER_STEPS, fill_level, fill_parts, health_level, mana_level, super_level  # noqa: E402
from landryl.abilities import MANA, MANA_MAX, MANA_UNIT, mana_short_objective  # noqa: E402
from landryl.combat import ATTACKS, HEALTH_REGEN_EVERY, LIFE_STEAL_EVERY, PROJECTILE_STEP, PROJECTILE_STEPS, SKILL_CAP, SKILL_PASSIVE, SPELL_HOMING_MOST, ability_pace, cooldown_ticks  # noqa: E402
from landryl.combat import CHEST_DROP, HEALTH_SCALE, HIT_ELEMENTS, PROJECTILE_MAX_STEPS, SHARPNESS_PER_LEVEL, damage_taken  # noqa: E402
from landryl.abilities import boosted  # noqa: E402
from landryl.impact import CHIP_ITEM, CHIP_SIZE, CHIP_STEP, GROUND, HOLD, HOLD_SPREAD, LEGACY_BROKEN, RISE_TICKS, RUBBLE, RUBBLE_DOWN, RUBBLE_UP, SINK_TICKS, SUNK, VARIANTS  # noqa: E402
from landryl.impact import CRATER, HEAVE_UP, STAIRS_YAW, SUNK_SIZE  # noqa: E402
from landryl.terrain import CLIMB, DROP  # noqa: E402
from landryl.impact import SHAKE, SHAKE_REACH, SHAKE_RINGS, crater_columns, rubble, shake_path, trench_columns, turned  # noqa: E402
from landryl.moves import ANIMATIONS, GATHER_RAISE, LINGER_TICKS, LOWER_TICKS, MOVES  # noqa: E402
from landryl.vfx import CRACKED, DISPLAY_LIMIT, DISPLAY_LIMIT_FIRST, DISPLAYS, OPTIONS  # noqa: E402
from landryl.identifications import IDENTIFICATIONS  # noqa: E402
from landryl.weapon import RAW_DAMAGE_SHARE, RAW_TIER_SHARE, SOLIS_RANGES, category_damage  # noqa: E402

ROOT = Path(__file__).resolve().parents[1]
EVENTS = {move.name: [tick for tick, _ in move.events if tick is not None] for move in MOVES}  # ticks of a move's events
WEAPON = {"acies": "test_acies", "gladius": "test_gladius", "gravis": "test_gravis", "hasta": "test_hasta", "telum": "test_telum", "focus": "false_orb_of_dominance"}
HELD_FOR = 4  # ticks the pack still counts the attack button as held after the last use the game reports
CRIT = 1500  # a critical hit, thousandths of the hit


def numbers(category, of="ability"):
    """The numbers the texts of the nodes do not give: of a category's abilities, or of its
    attacks (`of` "move")."""
    path = f"ability/{category}.mcfunction" if of == "ability" else f"move/{category}/attack.mcfunction"
    text = (ROOT / "src/data/weapons/function" / path).read_text(encoding="utf-8")
    return {name: float(value) if "." in value else int(value) for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", text, re.M)}


def named(hits):
    return [(tick, entity.name, amount) for tick, entity, amount in hits]


def plain_hit(weapon):
    game = Game(weapon)
    target = game.mob(0, 2)
    game.tick(hold=True)
    game.tick(count=30)
    return game.hits(target)[0][2]


PLAIN = {category: plain_hit(weapon) for category, weapon in WEAPON.items()}


def paced_hit(category):
    """100% of an ability with the test weapon of a category: its plain hit × the pace of its
    attack speed (weapons:combat/pace)."""
    return PLAIN[category] * ability_pace(Game(WEAPON[category]).score("weapons.speed_tier")) // 1000


PACED = {category: paced_hit(category) for category in WEAPON}


def play(category, key, nodes=None):
    """A game with the node of the ability bought, the player at full health."""
    game = Game(WEAPON[category], nodes=[key, *(nodes or [])])
    game.world.set_score(game.player, "weapons.hp", game.score("weapons.max_hp"))
    return game


def effects(game):
    """The effects in the world (item displays of weapons:vfx)."""
    return [e for e in game.world.entities if e.type == "minecraft:item_display" and "weapons.vfx" in e.tags]


def shown(game, since=0):
    """Effects shown from a tick on: how many."""
    return sum(1 for tick, what, entity, _ in game.world.log if what == "summon" and tick >= since and "weapons.vfx" in entity.tags)


def effects_made(game, since=0):
    """The effect displays summoned from a tick on, each with where it was summoned."""
    return [(entity, at) for tick, what, entity, at in game.world.log
            if what == "summon" and tick >= since and entity.type == "minecraft:item_display" and "weapons.vfx" in entity.tags]


def things(game, tag):
    return [e for e in game.world.entities if tag in e.tags]


def model_of(entity):
    """The item model an item display shows (weapons:vfx/<sprite>_<palette>_<kind> for a
    sprite, weapons:thing/<name>[_<palette>] for a 3D model)."""
    return str(entity.nbt.getCompoundOrEmpty("item").getCompoundOrEmpty("components").getStringOr("minecraft:item_model", ""))


def look_of(rot):
    """The unit vector something turned (yaw, pitch) looks along, as the game has it."""
    yaw, pitch = math.radians(rot[0]), math.radians(rot[1])
    return (-math.sin(yaw) * math.cos(pitch), -math.sin(pitch), math.cos(yaw) * math.cos(pitch))


def towards(start, end):
    """The unit vector from a point to another."""
    span = math.dist(start, end)
    return tuple((b - a) / span for a, b in zip(start, end))


def chest_of(entity):
    """The point what reaches for an enemy aims at (weapons:combat/chest): CHEST_DROP under
    its eyes, or its eyes when it is no taller than a block (they are in its body)."""
    return (entity.pos[0], entity.pos[1] + entity.eye - (CHEST_DROP if entity.height > 1 else 0.0), entity.pos[2])


def frames_shown(game, entity):
    """(tick, frame) of every frame a function asked a display to show."""
    return [(tick, int(what[1].rpartition("_")[2])) for tick, kind, changed, what in game.world.log
            if kind == "item" and changed is entity and what[1].startswith("weapons:vfx/frame_")]


def taunts(game):
    """(tick, who was made to turn, type of who drew it) of every taunt."""
    return [(tick, getattr(entity, "name", entity.type.split(":")[1]), by.type.split(":")[1]) for tick, what, entity, by in game.world.log if what == "taunt"]


def angers(game):
    """(tick, neutral mob, what it was made angry at) of every change of target by anger."""
    return [(tick, getattr(entity, "name", entity.type.split(":")[1]), getattr(at, "name", at and at.type.split(":")[1])) for tick, what, entity, at in game.world.log if what == "anger"]


LIFT_PUSH = impulse_number("lift")


def launch_state(game):
    """(the push of this tick, the push asked for the next one) of the player."""
    return (game.score("weapons.impulse") or 0, game.score("weapons.launch") or 0)


def move_to(game, right, ahead, yaw=None):
    """The player somewhere else (the model has no physics)."""
    game.player.pos = (0.5 - right, 64.0, 0.5 + ahead)
    if yaw is not None:
        game.player.rot = (float(yaw), 0.0)


def polar(game, degrees_right, distance):
    """An enemy at an angle from the view line."""
    return game.mob(distance * math.sin(math.radians(degrees_right)), distance * math.cos(math.radians(degrees_right)), name=f"{degrees_right}deg")


def lands(thrown, distance, steps=PROJECTILE_STEPS, reach=0.5):
    """The tick a projectile thrown from the eyes on tick `thrown`, flying level, touches an
    enemy standing `distance` blocks ahead. It starts 0.3 blocks ahead of the eyes and moves
    `steps` times PROJECTILE_STEP a tick, the first time on the tick it is thrown; after each
    step it touches what is within `reach` of it (0.5: the block around it; 1.5: a wide one),
    and the enemy is 0.6 wide."""
    moved = math.floor((distance - reach - 0.3 - 0.3) / PROJECTILE_STEP + 1e-9) + 1
    return thrown + math.ceil(max(moved, 1) / steps) - 1


def sign(value):
    return 0 if abs(value) < 1e-6 else (1 if value > 0 else -1)


def icons(game, enemy):
    """Names of the icons over an enemy."""
    return sorted(tag.removeprefix("weapons.icon.") for e in game.world.entities if e.vehicle is enemy for tag in e.tags if tag.startswith("weapons.icon."))


def amounts(game, name):
    """The damage of every hit an enemy took, in order."""
    return [amount for _, hit, amount in named(game.hits()) if hit == name]


def swing(game, ticks=None):
    """One attack of the weapon: the button pressed for a tick, then the time of its cooldown
    (so the next one can start) or `ticks`."""
    game.tick(hold=True)
    game.tick(count=ticks or cooldown_ticks()[game.score("weapons.speed_tier")] + 4)


def let_go(game, key):
    """The key of an ability that goes on is pressed again (the ability asked for once more);
    returns the tick the ability is let go on: a press alone counts once no other event of
    the key has followed it within CHANNEL_REPEAT ticks (it could be a key held down)."""
    game.cast(key)
    return game.world.tick + CHANNEL_REPEAT + 1


# =============================================================== pushes
def pushes():
    """The pushes of the abilities against the game's rules for a moving player (landryl/abilities.py
    travel): the distance of each preset on flat ground, and the same along the ground whatever
    the pitch."""
    for name, variants in PRESETS.items():
        if name == "lift":
            continue
        distance = int(re.search(r"_(\d+)", name).group(1))
        for variant, (ahead, up) in variants.items():
            near(f"push {name}{variant}: {distance} blocks on flat ground", (travel(ahead.magnitude, up.magnitude)[0],), (distance,), 0.05)
    for pitch in (-89.0, -50.0, 0.0, 33.0, 60.0, 89.9):
        variant = PRESETS["dash_6@"][f"{PITCH_BANDS[pitch_band(pitch)]}"]
        p = math.radians(pitch)
        # the view's axes in the world for this pitch: ahead (cos p, -sin p), up (sin p, cos p) (along, height)
        along = sum(c * a for c, a in zip(variant[0].direction[1:], (math.sin(p), math.cos(p))))
        height = sum(c * h for c, h in zip(variant[1].direction[1:], (math.cos(p), -math.sin(p))))
        near(f"push dash_6 looking at pitch {pitch}: the same along the ground and up as looking level", (along, height), (1.0, 1.0), 0.04)


# =============================================================== casting
def casting():
    b = PACED["acies"]
    hit = EVENTS["acies_puncture"][0]

    game = Game("test_acies")
    game.mob(0, 2, name="front")
    game.cast("puncture")
    game.tick(count=12)
    check("an ability whose node is not bought is not cast", (game.moves(), game.hits()), ([], []))
    game.cast("puncture", test=True)
    game.tick(count=12)
    check("the test panel casts it without the node", [move for _, move in game.moves()], ["acies_puncture"])

    game = Game("test_gladius")
    game.world.set_score(game.player, "weapons.node.acies.puncture", 1)
    game.world.run("weapons:ability/acies/puncture", game.context())
    game.tick(count=12)
    check("an ability of another category than the held weapon's is not cast", game.moves(), [])

    game = play("acies", "puncture")
    game.mob(0, 2, name="front")
    game.tick(hold=True)  # a stab starts on tick 1
    busy = game.score("weapons.busy")
    game.cast("puncture")
    check("asked for during an attack: it waits", (game.score("weapons.cast") >= 1, [move for _, move in game.moves()]), (True, ["acies_stab"]))
    game.tick(count=20)
    check("it starts when the attack has nothing left to do", game.moves()[1], (1 + busy, "acies_puncture"))
    check("and lands", named(game.hits())[-1], (1 + busy + hit, "front", b * 1800 // 1000 * CRIT // 1000))

    game = play("acies", "puncture")
    game.tick(hold=True)
    game.world.set_score(game.player, "weapons.busy", CAST_BUFFER + 5)  # an attack that takes long
    game.cast("puncture")
    for _ in range(CAST_BUFFER + 6):
        game.world.set_score(game.player, "weapons.busy", max(game.score("weapons.busy"), 2))
        game.tick()
    game.tick(count=10)
    check(f"it does not wait longer than {CAST_BUFFER} ticks", ([move for _, move in game.moves()], game.score("weapons.cast")), (["acies_stab"], 0))

    game = play("acies", "puncture")
    before = game.world.calls.get("weapons:ability/acies", 0)
    game.world.run("weapons:ability/list", game.context())
    check("weapons:ability/list shows the panel of the held weapon's category", game.world.calls.get("weapons:ability/acies", 0) - before, 1)

    made = {category: sorted(keys) for category, keys in ABILITIES.items()}
    wanted = {}
    for category in WEAPON:
        text = (ROOT / f"definitions/tree_{category}.bolt").read_text(encoding="utf-8")
        wanted[category] = sorted(re.sub(r"[^a-z0-9]+", "_", name.lower()).strip("_") for name in re.findall(r'ability\("([^"]+)"', text))
    check("every ability node of every tree is made", made, wanted)
    made = {category: sorted(keys) for category, keys in ULTIMATES.items()}
    wanted = {}
    for category in WEAPON:
        text = (ROOT / f"definitions/tree_{category}.bolt").read_text(encoding="utf-8")
        wanted[category] = sorted(re.sub(r"[^a-z0-9]+", "_", name.lower()).strip("_") for name in re.findall(r'ultimate\("([^"]+)"', text))
    check("every ultimate node of every tree is made", made, wanted)

    # --- mana: an ability of MANA_ABILITIES is cast only with its mana, which is spent when
    # it starts and given back when it finds nothing to act on; it has no cooldown at all,
    # only the guard of RECAST ticks (docs/spells "Mana"). The regen is frozen where an exact
    # pool is read (Mana Regen set to -MANA_REGEN: nothing comes back).
    def frozen(game):
        game.world.set_score(game.player, "weapons.id.manaRegen", -MANA_REGEN)

    never_both = []
    for both_category in ABILITIES:
        for both_key in ABILITIES[both_category]:
            both_cost = node_cost(both_category, game_node_name(both_category, both_key))
            if (ability_mana(both_category, both_key, both_cost) > 0) == (ability_cooldown(both_category, both_key, both_cost) > 0):
                never_both.append((both_category, both_key))
    check("mana: each of the 54 abilities has a mana cost or a cooldown, never both", never_both, [])

    cost = ability_mana("acies", "shadowstep", node_cost("acies", "Shadowstep"))
    full = MANA_BASE[0] * MANA_UNIT
    game = play("acies", "shadowstep")
    check("mana: a new player holds a full pool, the base mana of level 1",
          (game.score("weapons.mana_max"), game.score("weapons.mana")), (MANA_BASE[0], full))
    frozen(game)
    game.mob(0, 3, name="front")
    game.world.set_score(game.player, "weapons.mana", cost * MANA_UNIT - 1)
    game.cast("shadowstep", wait=True)
    game.tick(count=3)
    check("mana: an ability that costs mana is not cast without it, and nothing is taken",
          (game.score("weapons.rc.acies.shadowstep") or 0, game.score("weapons.mana")), (0, cost * MANA_UNIT - 1))
    game.world.set_score(game.player, "weapons.mana", cost * MANA_UNIT)
    game.cast("shadowstep", wait=True)
    game.tick(count=3)
    check(f"mana: with its {cost} mana it is cast, and the mana is spent when it starts; no cooldown score is set, only the guard",
          (game.score("weapons.rc.acies.shadowstep") > 0, game.score("weapons.cd.acies.shadowstep"), game.score("weapons.mana")), (True, None, 0))

    game = play("acies", "shadowstep")
    frozen(game)
    game.cast("shadowstep")
    game.tick(count=3)
    check("mana: shadowstep with nobody to step behind gives its mana back, and still waits for the guard",
          (game.score("weapons.mana"), game.score("weapons.rc.acies.shadowstep") > 0), (full, True))

    game = Game("test_acies")
    frozen(game)
    game.world.set_score(game.player, "weapons.mana", 0)
    game.mob(0, 3, name="front")
    game.cast("shadowstep", test=True)
    game.tick(count=3)
    check("mana: the test panel needs no mana, and spends none",
          (game.score("weapons.rc.acies.shadowstep") > 0, game.score("weapons.mana")), (True, 0))

    game = play("acies", "shadowstep")
    frozen(game)
    game.player.gamemode = "creative"
    game.mob(0, 3, name="front")
    game.world.set_score(game.player, "weapons.mana", cost * MANA_UNIT // 2)
    game.cast("shadowstep", wait=True)
    game.tick(count=3)
    check("mana: creative waits for none, and what there is is still spent",
          (game.score("weapons.rc.acies.shadowstep") > 0, game.score("weapons.mana")), (True, 0))

    # --- the guard (RECAST, weapons.rc.<category>.<key>): a held Q or F repeats like a typed
    # letter, so an ability that costs mana asked for again within RECAST ticks of its own
    # last start does nothing, silently: no message (the function returns 0), nothing spent
    game = play("acies", "shadowstep")
    frozen(game)
    game.mob(0, 3, name="front")
    game.cast("shadowstep", wait=True)
    game.tick()
    spent = full - game.score("weapons.mana")
    answered = game.cast("shadowstep", wait=True)
    game.tick(count=RECAST - 2)
    check("the guard: cast again inside it, nothing happens and nothing is spent, silently",
          (answered, full - game.score("weapons.mana"), game.score("weapons.rc.acies.shadowstep") > 0), (0, spent, True))
    game.tick()
    game.cast("shadowstep", wait=True)
    game.tick()
    check("the guard: the first tick after it, the ability casts again",
          (full - game.score("weapons.mana"), game.score("weapons.rc.acies.shadowstep") > 0), (2 * spent, True))

    game = play("acies", "shadowstep")
    frozen(game)
    game.mob(0, 3, name="front")
    for _ in range(2 * RECAST + 5):
        game.cast("shadowstep", wait=True)
        game.tick()
    check("the guard: a key held down casts once a second",
          (full - game.score("weapons.mana")) // (cost * MANA_UNIT), 3)

    # what a cast that fails says: "Not enough mana" belongs to the abilities that cost mana,
    # "not ready" to the ones with a cooldown (the compiled casts)
    step_lines = "\n".join(game.world.function("weapons:ability/acies/shadowstep"))
    wait_lines = "\n".join(game.world.function("weapons:ability/acies/puncture"))
    check("the cast of an ability that costs mana says only \"Not enough mana\", one with a cooldown only \"not ready\"",
          ("Not enough mana" in step_lines, "not ready" in step_lines, "not ready" in wait_lines, "Not enough mana" in wait_lines),
          (True, False, True, False))

    # an ability to hold pays when it starts, and nothing more while it goes on
    hold_cost = ability_mana("focus", "incinerate", node_cost("focus", "Incinerate"))
    game = play("focus", "incinerate")
    frozen(game)
    game.cast("incinerate")
    game.tick(count=4)
    paid = game.score("weapons.mana_max") * MANA_UNIT - game.score("weapons.mana")
    game.tick(count=10)
    check(f"mana: an ability to hold pays its {hold_cost} when it starts, once",
          (game.score("weapons.channel") > 0, paid, game.score("weapons.mana_max") * MANA_UNIT - game.score("weapons.mana")),
          (True, hold_cost * MANA_UNIT, hold_cost * MANA_UNIT))

    # the slots whose ability cannot be paid (weapons.mana_short.<slot>, for the HUD)
    game = Game("test_acies", nodes=["puncture", "shadowstep"])
    frozen(game)
    game.world.set_score(game.player, slot_objective("acies", 1), ability_number("acies", "puncture"))
    game.world.set_score(game.player, slot_objective("acies", 2), ability_number("acies", "shadowstep"))
    game.world.set_score(game.player, "weapons.mana", cost * MANA_UNIT - 1)
    game.tick()
    shorts = [game.score(f"weapons.mana_short.{slot}") for slot in (1, 2, 3)]
    check("mana: with too little mana only the slot of the ability that costs some is short (an empty slot and a technique are not)",
          shorts, [0, 1, 0])
    game.world.set_score(game.player, "weapons.mana", cost * MANA_UNIT)
    game.tick()
    check("mana: with enough mana the slot can be paid again", [game.score(f"weapons.mana_short.{slot}") for slot in (1, 2, 3)], [0, 0, 0])


# =============================================================== cooldowns, super, slots
def node_cost(category, name):
    """The cost of a node in its tree (definitions/tree_<category>.bolt)."""
    text = (ROOT / f"definitions/tree_{category}.bolt").read_text(encoding="utf-8")
    return int(re.search(rf'\("{re.escape(name)}", cost=(\d+)', text).group(1))


def ultimate_game(category, key, nodes=None):
    """A game with the node of an ultimate bought, it the ultimate in use (its style), the super
    full and the player at full health."""
    game = Game(WEAPON[category], nodes=[key, *(nodes or [])], ultimate=ULTIMATES[category].index(key) + 1)
    game.world.set_score(game.player, "weapons.hp", game.score("weapons.max_hp"))
    game.world.set_score(game.player, "weapons.super", SUPER_FULL)
    return game


def calls(game, function):
    return game.world.calls.get(function, 0)


def cooldowns():
    b = PACED["acies"]
    cooling = "weapons.cd.acies.puncture"

    # --- the cooldown of an ability, by the cost of its node
    game = play("acies", "puncture")
    game.mob(0, 2, name="front")
    game.cast("puncture")
    game.tick()
    check("an ability cast with its node: its cooldown starts, by the cost of the node (and goes down from that tick)",
          game.score(cooling), ability_cooldown("acies", "puncture", node_cost("acies", "Puncture")) - 1)
    game.tick(count=20)
    game.cast("puncture", wait=True)
    game.tick(count=12)
    check("cast again while it cools down: nothing happens", [move for _, move in game.moves()], ["acies_puncture"])
    game.cast("puncture", test=True)
    game.tick(count=12)
    check("the test panel does not wait for the cooldown", [move for _, move in game.moves()], ["acies_puncture"] * 2)
    game.world.run("weapons:ability/ready", game.context())
    check("[ready everything]: no cooldown left", game.score(cooling), 0)
    game.cast("puncture", wait=True)
    game.tick(count=12)
    check("then it can be cast again", [move for _, move in game.moves()], ["acies_puncture"] * 3)
    left = game.score(cooling)
    game.tick(count=10)
    check("a cooldown goes down by one a tick", game.score(cooling), left - 10)

    # --- nothing to act on: the cooldown is given back (shadowstep costs mana now: its own
    # refund is in the mana checks of casting())
    game = play("telum", "sniper_s_mark")
    game.cast("sniper_s_mark")
    game.tick(count=3)
    check("sniper's mark with nobody to mark: its cooldown is given back", game.score("weapons.cd.telum.sniper_s_mark"), 0)

    # --- an ability that costs mana has no cooldown at all: casting it never sets its
    # cooldown score, only the guard of RECAST ticks
    check("23 of the 54 abilities cost mana, none of the Telum, every one of the Focus",
          (sum(len(keys) for keys in MANA_ABILITIES.values()), MANA_ABILITIES["telum"], MANA_ABILITIES["focus"]),
          (23, (), ABILITIES["focus"]))
    for mana_category, mana_key in (("acies", "shadowstep"), ("gladius", "wind_slash"), ("gravis", "thunderclap"), ("hasta", "whirlpool"), ("focus", "fireball")):
        game = play(mana_category, mana_key)
        game.mob(0, 3, name="front")
        game.cast(mana_key)
        game.tick()
        check(f"{mana_key} costs mana: no cooldown starts, only its guard",
              (game.score(f"weapons.cd.{mana_category}.{mana_key}"), (game.score(f"weapons.rc.{mana_category}.{mana_key}") or 0) > 0), (None, True))

    # --- Dash Strike: the second dash within 3 s of the first one's sweep does not wait for the cooldown
    game = play("gladius", "dash_strike")
    game.cast("dash_strike")
    game.tick(count=1 + EVENTS["gladius_dash"][1] + 2)
    game.cast("dash_strike", wait=True)
    game.tick(count=3)
    check("dash strike: the second dash comes during the cooldown", [move for _, move in game.moves()], ["gladius_dash"] * 2)

    # --- the super: by itself and by the damage dealt, at the two rates of landryl/abilities.py,
    # and only while the weapon in the hand is of a category whose ultimate is in use
    check("the super's rates: alone it is full in about 4 minutes, and a hit of 100% gives 0.6% of it",
          (210 <= SUPER_FULL // SUPER_PER_TICK // 20 <= 270, SUPER_PER_HIT * 1000 // SUPER_FULL), (True, 6))
    game = Game("test_acies", ultimate=1)
    game.tick(count=10)
    check("with an ultimate of the held weapon's category in use the super fills by itself every tick", game.score("weapons.super"), 10 * SUPER_PER_TICK)
    game.mob(0, 2, name="front")
    before, since = game.score("weapons.super"), game.world.tick
    swing(game)
    gained = game.score("weapons.super") - before - (game.world.tick - since) * SUPER_PER_TICK
    check("a hit of 100% fills 0.6% more of it", (len(game.hits()), gained), (1, SUPER_PER_HIT))
    game.world.set_score(game.player, "weapons.super", SUPER_FULL - 1)
    game.tick(count=3)
    check("never more than full", game.score("weapons.super"), SUPER_FULL)
    game = Game("test_acies")
    game.mob(0, 2, name="front")
    game.tick(count=10)
    swing(game)
    check("with no ultimate in use the super does not move, by itself or with a hit",
          (len(game.hits()), game.score("weapons.super")), (1, 0))
    game = Game("test_acies", ultimate=1)
    game.tick(count=10)
    held_super = game.score("weapons.super")
    game.player.selected = 4  # nothing in the hand
    game.check()
    game.tick(count=10)
    check("the weapon put away: the super keeps what it holds and does not move", game.score("weapons.super"), held_super)
    game.player.selected = 0
    game.check()
    game.tick(count=10)
    check("the weapon taken in hand again: it fills on from what it held", game.score("weapons.super"), held_super + 10 * SUPER_PER_TICK)
    game = Game("test_acies")
    game.world.run("weapons:ability/ready", game.context())
    check("[ready everything] fills the super with no ultimate in use", game.score("weapons.super"), SUPER_FULL)

    # --- an ultimate: its node, in use, and a full super
    game = ultimate_game("acies", "death_sentence")
    game.mob(0, 4, name="front")
    game.world.set_score(game.player, "weapons.super", SUPER_FULL - 1000)
    game.cast("death_sentence")
    game.tick(count=5)
    check("an ultimate waits for a full super", game.moves(), [])
    game = Game("test_acies", nodes=["death_sentence"], ultimate=ULTIMATES["acies"].index("death_sentence") + 2)
    game.world.set_score(game.player, "weapons.super", SUPER_FULL)
    game.cast("death_sentence")
    game.tick(count=5)
    check("an ultimate that is not the one in use is not cast", game.moves(), [])
    game = ultimate_game("acies", "death_sentence")
    game.mob(0, 4, name="front")
    game.cast("death_sentence")
    game.tick()
    check("cast with a full super: it starts and the super is spent", ([move for _, move in game.moves()], game.score("weapons.super")), (["acies_sentence"], SUPER_PER_TICK))
    game = Game("test_acies", ultimate=2)  # another style in use: the super moves, the test cast needs nothing
    game.mob(0, 4, name="front")
    game.tick()
    game.cast("death_sentence", test=True)
    game.tick()
    check("from the test panel: no node, no super needed, and the super stays", ([move for _, move in game.moves()], game.score("weapons.super")), (["acies_sentence"], 2 * SUPER_PER_TICK))

    # --- creative: nothing waits for a cooldown or the super; both are shown and spent alike
    game = play("acies", "puncture")
    game.player.gamemode = "creative"
    game.mob(0, 2, name="front")
    game.cast("puncture")
    game.tick(count=12)
    game.cast("puncture", wait=True)
    game.tick(count=12)
    check("creative: an ability is cast again while it cools down, and its cooldown still starts",
          ([move for _, move in game.moves()], game.score(cooling) > 0), (["acies_puncture"] * 2, True))
    game = ultimate_game("acies", "death_sentence")
    game.player.gamemode = "creative"
    game.mob(0, 4, name="front")
    game.world.set_score(game.player, "weapons.super", 0)
    game.cast("death_sentence")
    game.tick()
    check("creative: an ultimate is cast with the super not full, and spends it",
          ([move for _, move in game.moves()], game.score("weapons.super")), (["acies_sentence"], SUPER_PER_TICK))
    game = Game("test_acies", nodes=["death_sentence"], ultimate=ULTIMATES["acies"].index("death_sentence") + 2)
    game.player.gamemode = "creative"
    game.cast("death_sentence")
    game.tick(count=5)
    check("creative: an ultimate that is not the one in use is still not cast", game.moves(), [])


# =============================================================== the loadout and the keys
def loadout():
    """G (weapons:loadout/*): which abilities the slots hold and which ultimate is in use, chosen
    with two clicks; what starts anew when they change, or the weapon does; the keys
    (weapons:ability/key/*) cast them."""
    keys = ABILITIES["acies"]
    ultimates = ULTIMATES["acies"]
    attack = ATTACKS["acies"]

    def click(game, code, category="acies"):
        game.world.set_score(game.player, LOADOUT, loadout_value(ATTACKS[category], code))
        game.world.run("weapons:loadout/trigger", game.context())

    def on_slot(game, slot):
        click(game, LOADOUT_SLOT + slot)

    def on_ability(game, key):
        click(game, LOADOUT_ABILITY + ability_number("acies", key))

    def on_ultimate(game, key):
        click(game, LOADOUT_ULTIMATE + ultimates.index(key) + 1)

    def slots(game, category="acies"):
        return [game.score(slot_objective(category, slot)) or 0 for slot in range(1, 4)]

    def chosen(game):
        return game.score(LOADOUT_PICKED) or 0

    def number(key):
        return ability_number("acies", key)

    def cooling(game, key):
        return game.score(f"weapons.cd.acies.{key}") or 0

    game = Game("test_acies", nodes=[keys[0], keys[4], keys[8], ultimates[1], ultimates[2]])
    sent = []
    game.world.stubs["weapons:loadout/show"] = lambda world, context: sent.append(world.storage["weapons:tmp"].getCompoundOrEmpty("loadout_show").get("dialog").copy())
    on_ability(game, keys[1])
    check("loadout: an ability not bought cannot be chosen", chosen(game), 0)
    on_ability(game, keys[4])
    check("loadout: a click on a bought ability chooses it", chosen(game), loadout_value(attack, LOADOUT_ABILITY + number(keys[4])))
    on_slot(game, 1)
    full = ability_cooldown("acies", "riposte", node_cost("acies", "Riposte"))
    check("loadout: then a click on a slot puts it there, starting with no energy (its whole cooldown)",
          (slots(game), cooling(game, keys[4]), chosen(game)), ([number(keys[4]), 0, 0], full, 0))
    on_slot(game, 2)
    on_ability(game, keys[8])
    check("loadout: a slot first, then an ability: the same", slots(game), [number(keys[4]), number(keys[8]), 0])
    check("loadout: an ability that costs mana put into a slot is ready at once: no cooldown, no guard",
          (cooling(game, keys[8]), game.score(f"weapons.rc.acies.{keys[8]}") or 0), (0, 0))
    game.world.set_score(game.player, f"weapons.cd.acies.{keys[4]}", 0)
    on_ability(game, keys[4])
    on_slot(game, 3)
    check("loadout: an ability already in a slot only changes slot, and keeps its energy",
          (slots(game), cooling(game, keys[4])), ([0, number(keys[8]), number(keys[4])], 0))
    game.world.set_score(game.player, f"weapons.cd.acies.{keys[8]}", 37)
    on_slot(game, 1)
    on_slot(game, 2)
    check("loadout: two slots swap what they hold (an empty one too), each ability with its energy",
          (slots(game), cooling(game, keys[8]), cooling(game, keys[4])), ([number(keys[8]), 0, number(keys[4])], 37, 0))
    on_slot(game, 3)
    on_slot(game, 1)
    check("loadout: two full slots swap too", slots(game), [number(keys[4]), 0, number(keys[8])])
    on_slot(game, 3)
    on_slot(game, 3)
    check("loadout: a second click on the same slot lets it go", (chosen(game), slots(game)), (0, [number(keys[4]), 0, number(keys[8])]))
    on_slot(game, 3)
    click(game, LOADOUT_EMPTY)
    on_ability(game, keys[4])
    click(game, LOADOUT_EMPTY)
    check("loadout: Empty takes away what the slot chosen holds, or the ability chosen", (slots(game), chosen(game)), ([0, 0, 0], 0))

    game.world.set_score(game.player, "weapons.super", SUPER_FULL)
    on_ultimate(game, ultimates[0])
    on_slot(game, 4)
    check("loadout: an ultimate not bought cannot be chosen (the Shift slot is chosen instead)",
          (game.score("weapons.ultimate.acies") or 0, chosen(game)), (0, loadout_value(attack, LOADOUT_SLOT + 4)))
    on_ultimate(game, ultimates[1])
    check("loadout: the Shift slot, then a bought ultimate: it is in use; the first one keeps the super",
          (game.score("weapons.ultimate.acies"), game.score("weapons.super"), chosen(game)), (2, SUPER_FULL, 0))
    on_ultimate(game, ultimates[2])
    on_slot(game, 1)
    check("loadout: an ultimate does not go into a slot of the abilities", (game.score("weapons.ultimate.acies"), slots(game)), (2, [0, 0, 0]))
    on_ultimate(game, ultimates[2])
    on_slot(game, 4)
    check("loadout: another ultimate in use starts the super from empty", (game.score("weapons.ultimate.acies"), game.score("weapons.super")), (3, 0))

    import jpype
    from game import jvm
    from net.minecraft.nbt import NbtOps
    from net.minecraft.resources import RegistryOps
    ops = RegistryOps.create(NbtOps.INSTANCE, jvm.registries())
    codec = jpype.JClass("net.minecraft.server.dialog.Dialog").DIRECT_CODEC
    errors = [str(codec.parse(ops, made).error().get().message()) for made in sent if codec.parse(ops, made).error().isPresent()]
    check("loadout: the loadout is shown again after every click, a dialog the game reads", (len(sent), errors), (24, []))
    on_slot(game, 1)
    shown = str(sent[-1])
    can_click = [f'set {loadout_value(attack, LOADOUT_ABILITY + number(key))}"' in shown for key in keys]
    check("loadout: only the bought abilities can be clicked", can_click, [key in (keys[0], keys[4], keys[8]) for key in keys])
    check("loadout: every slot can", [f'set {loadout_value(attack, LOADOUT_SLOT + slot)}"' in shown for slot in range(1, 5)], [True] * 4)
    check("loadout: the ultimates on top of the columns, the bought ones clickable",
          [f'set {loadout_value(attack, LOADOUT_ULTIMATE + style)}"' in shown for style in range(1, 4)], [False, True, True])
    check("loadout: what was chosen turns white", shown.count('"#FFFFFF"') > str(sent[-2]).count('"#FFFFFF"'), True)
    check("loadout: the hover text of an ability that costs mana says its mana and no cooldown; a technique its cooldown in seconds",
          (f"Mana: {ability_mana('acies', 'shadowstep', node_cost('acies', 'Shadowstep'))}" in shown, "Cooldown: 0 s" in shown,
           f"Cooldown: {ability_cooldown('acies', 'riposte', node_cost('acies', 'Riposte')) / 20:g} s" in shown), (True, False, True))

    # G: a value with no category (category 0) is for the held weapon; any category can be changed
    sent.clear()
    game.world.set_score(game.player, LOADOUT, 1)
    game.world.run("weapons:loadout/trigger", game.context())
    check("loadout: G's Equipped weapon opens the held weapon's loadout, nothing chosen", (len(sent), "Acies" in str(sent[-1]), chosen(game)), (1, True, 0))
    game.world.set_score(game.player, "weapons.node.gladius.mortal_strike", 1)
    click(game, LOADOUT_OPEN, "gladius")
    click(game, LOADOUT_ABILITY + ability_number("gladius", "mortal_strike"), "gladius")
    click(game, LOADOUT_SLOT + 2, "gladius")
    check("loadout: G opens any category's loadout, and it can be changed with an Acies in the hand",
          ("Gladius" in str(sent[1]), slots(game, "gladius"), slots(game)), (True, [0, ability_number("gladius", "mortal_strike"), 0], [0, 0, 0]))

    # --- a weapon of another category in the hand: its abilities start anew; the same category again: nothing
    game = Game("test_acies", nodes=[keys[0]])
    gladius_keys = ABILITIES["gladius"]
    give(game.player, "test_gladius", 2, "hotbar.1")
    give(game.player, "test_acies", 3, "hotbar.2")
    game.player.selected = 1
    game.check()
    check("weapon change: Gladius in the hand after Acies: every Gladius ability with a cooldown starts anew; one that costs mana has none and is ready at once",
          [game.score(f"weapons.cd.gladius.{key}") or 0 for key in gladius_keys], [ability_cooldown("gladius", key, node_cost("gladius", game_node_name("gladius", key))) for key in gladius_keys])
    for key in keys:
        game.world.set_score(game.player, f"weapons.cd.acies.{key}", 0)
    game.player.selected = 4  # nothing in the hand
    game.check()
    game.player.selected = 0
    game.check()
    check("weapon change: Gladius, nothing in the hand, then Acies: every Acies ability with a cooldown starts anew",
          [game.score(f"weapons.cd.acies.{key}") or 0 for key in keys], [ability_cooldown("acies", key, node_cost("acies", game_node_name("acies", key))) for key in keys])
    for key in keys:
        game.world.set_score(game.player, f"weapons.cd.acies.{key}", 0)
    game.player.selected = 2
    game.check()
    game.player.selected = 4
    game.check()
    game.player.selected = 0
    game.check()
    check("weapon change: another Acies, nothing in the hand, Acies again: nothing starts anew",
          [game.score(f"weapons.cd.acies.{key}") or 0 for key in keys], [0] * len(keys))

    # --- the keys: left click, Q and F cast slots 1 to 3; Shift held more than a second the ultimate
    game = Game("test_acies", nodes=[*keys[:3], ultimates[0]], ultimate=1)
    for slot in range(3):
        game.world.set_score(game.player, slot_objective("acies", slot + 1), slot + 1)
    game.world.set_score(game.player, "weapons.super", SUPER_FULL)
    game.world.run("weapons:ability/key/left", game.context())
    for slot in range(2, 5):
        game.world.run(f"weapons:ability/slot/{slot}", game.context())
    check("keys: the left click casts slot 1; slots 2 and 3 their abilities, slot 4 the ultimate in use",
          [calls(game, f"weapons:ability/acies/{key}") for key in (*keys[:3], ultimates[0])], [1, 1, 1, 1])

    def keyed():
        """A game whose weapon (hotbar 0, selected) knows its slot, the loadout slots filled."""
        made = Game("test_acies", nodes=list(keys[:3]))
        for key_slot in range(3):
            made.world.set_score(made.player, slot_objective("acies", key_slot + 1), key_slot + 1)
        made.world.apply_modifier(made.player.items["hotbar.0"], "weapons:slot/hotbar_0")
        return made

    def held(game):
        weapon = game.player.items.get("hotbar.0")
        return weapon is not None and weapon["id"] == "minecraft:carrot_on_a_stick"

    game = keyed()
    game.player.items["weapon.offhand"] = game.player.items.pop("hotbar.0")
    game.world.run("weapons:ability/key", game.context())
    check("keys: F (the weapon swapped into the off hand) puts it back and casts slot 3",
          (held(game), [calls(game, f"weapons:ability/acies/{key}") for key in keys[:3]]), (True, [0, 0, 1]))
    game = keyed()
    thrown = Entity("item", game.player.pos)
    thrown.items["contents"] = game.player.items.pop("hotbar.0")
    thrown.nbt.put("Thrower", snbt(f"[I; {game.player.number}, 0, 0, 0]"))
    game.world.entities.append(thrown)
    game.world.set_score(game.player, "weapons.dropped", 1)
    game.world.run("weapons:ability/key", game.context())
    check("keys: Q (the weapon dropped from the hand) puts it back, the item on the ground gone, and casts slot 2",
          (held(game), thrown.removed, [calls(game, f"weapons:ability/acies/{key}") for key in keys[:3]]), (True, True, [0, 1, 0]))
    game = keyed()
    stranger = Entity("item", game.player.pos)
    stranger.items["contents"] = game.player.items.pop("hotbar.0")
    stranger.nbt.put("Thrower", snbt("[I; 99999, 0, 0, 0]"))
    game.world.entities.append(stranger)
    game.world.set_score(game.player, "weapons.dropped", 1)
    game.world.run("weapons:ability/key", game.context())
    check("keys: a weapon someone else threw stays on the ground", (held(game), stranger.removed), (False, False))
    game = Game("test_acies", nodes=[ultimates[0]], ultimate=1)
    game.world.set_score(game.player, "weapons.super", SUPER_FULL)
    game.player.sneaking = True
    for _ in range(ULTIMATE_HOLD + 30):
        game.world.run("weapons:ability/key", game.context())
        game.tick()
    check("keys: Shift held more than a second casts the ultimate, once: the weapon raised while it is held, then the move of the ultimate",
          [move for _, move in game.moves()], ["acies_ultimate", "acies_sentence"])
    game = Game("test_acies", nodes=[ultimates[0]], ultimate=1)
    game.world.set_score(game.player, "weapons.super", SUPER_FULL)
    game.player.sneaking = True
    for _ in range(ULTIMATE_HOLD - 2):
        game.world.run("weapons:ability/key", game.context())
        game.tick()
    game.player.sneaking = False
    for _ in range(5):
        game.world.run("weapons:ability/key", game.context())
        game.tick()
    check("keys: Shift let go before a second casts nothing: the weapon was raised, no more",
          ([move for _, move in game.moves()], calls(game, f"weapons:ability/acies/{ultimates[0]}")), (["acies_ultimate"], 0))


def game_node_name(category, key):
    """The name of the node of an ability in its tree (definitions/tree_<category>.bolt)."""
    text = (ROOT / f"definitions/tree_{category}.bolt").read_text(encoding="utf-8")
    for name in re.findall(r'(?:ability|ultimate)\("([^"]+)"', text):
        if re.sub(r"[^a-z0-9]+", "_", name.lower()).strip("_") == key:
            return name
    raise KeyError(key)


# =============================================================== the sub effects
def sub_effects():
    """The sub effects of the gear and of the skill tree that the abilities and the health
    read (docs/sub-effects): Spell Cooldown, Spell Range, Spell Duration, Life Steal, Health
    Regen. Each is set on the player as the gear would (weapons.id.<key>)."""
    # --- Spell Cooldown: the cooldown an ability starts × (100 + it)%, 30% of it at least
    full = ability_cooldown("acies", "puncture", node_cost("acies", "Puncture"))
    for percent, share in ((-20, 80), (25, 125), (-90, SPELL_COOLDOWN_LEAST)):
        game = play("acies", "puncture")
        game.world.set_score(game.player, "weapons.id.spellCooldown", percent)
        game.mob(0, 2)
        game.cast("puncture")
        game.tick()
        check(f"spell cooldown {percent:+d}%: the cooldown of an ability starts at {share}% of its own (one tick of it gone)", game.score("weapons.cd.acies.puncture"), full * share // 100 - 1)
    for points, percent, thousandths in ((50, 0, 850), (SKILL_CAP, -10, 600), (SKILL_CAP, -60, SPELL_COOLDOWN_LEAST * 10)):
        game = play("acies", "puncture")
        game.world.set_score(game.player, "weapons.skill.dexterity", points)
        game.world.set_score(game.player, "weapons.id.spellCooldown", percent)
        game.mob(0, 2)
        game.cast("puncture")
        game.tick()
        check(f"{points} Dexterity ({SKILL_PASSIVE['dexterity'] / 10:+g}% a point) and {percent:+d}% spell cooldown, one pool: {thousandths / 10:g}% of the cooldown", game.score("weapons.cd.acies.puncture"), full * thousandths // 1000 - 1)

    # --- Spell Cost: the mana of an ability × (100 + it)%, never below SPELL_COST_LEAST
    # percent of what is written (the cap of -70%)
    written = ability_mana("acies", "shadowstep", node_cost("acies", "Shadowstep"))
    for percent, paid in ((0, written), (50, written * 150 // 100), (-50, written // 2), (-90, written * SPELL_COST_LEAST // 100)):
        game = play("acies", "shadowstep")
        game.world.set_score(game.player, "weapons.id.manaRegen", -MANA_REGEN)  # the pool stands still
        game.world.set_score(game.player, "weapons.id.spellCost", percent)
        game.mob(0, 3, name="front")
        game.cast("shadowstep")
        game.tick()
        check(f"spell cost {percent:+d}%: shadowstep takes {paid} of its {written} mana",
              game.score("weapons.mana"), game.score("weapons.mana_max") * MANA_UNIT - paid * MANA_UNIT)

    # --- Max Mana: the most mana is the base of the player level plus the sub effect; a pool
    # over the most is cut to it, one below it is not refilled
    game = Game(WEAPON["gladius"])
    game.world.set_score(game.player, "weapons.id.rawMaxMana", 40)
    game.world.run("weapons:player/passives", game.context())
    check("max mana +40: the most grows, the pool is not refilled",
          (game.score("weapons.mana_max"), game.score("weapons.mana")), (MANA_BASE[0] + 40, MANA_BASE[0] * MANA_UNIT))
    game.world.set_score(game.player, "weapons.mana", (MANA_BASE[0] + 40) * MANA_UNIT)
    game.world.set_score(game.player, "weapons.id.rawMaxMana", 0)
    game.world.run("weapons:player/passives", game.context())
    check("max mana gone: a pool over the most is cut to it", game.score("weapons.mana"), MANA_BASE[0] * MANA_UNIT)
    game.world.set_score(game.player, "weapons.player_level", 100)
    game.world.run("weapons:player/passives", game.context())
    check(f"base mana by the player level: {MANA_BASE[1]} at the highest", game.score("weapons.mana_max"), MANA_BASE[1])

    # --- Mana Regen: MANA_REGEN plus the sub effect every MANA_REGEN_TICKS (never below
    # nothing), × (100% + 0.5% per point of Intelligence, +50% at most), a share every tick
    for regen, points in ((0, 0), (15, 0), (0, SKILL_CAP), (-MANA_REGEN - 10, 0)):
        per_tick = max(0, MANA_REGEN + regen) * (MANA_UNIT // MANA_REGEN_TICKS) * (1000 + SKILL_PASSIVE["intelligence"] * min(points, SKILL_CAP)) // 1000
        game = Game(WEAPON["gladius"])
        game.world.set_score(game.player, "weapons.id.manaRegen", regen)
        game.world.set_score(game.player, "weapons.skill.intelligence", points)
        game.world.set_score(game.player, "weapons.mana", 0)
        game.tick(count=10)
        check(f"mana regen {regen:+d}, {points} Intelligence: {per_tick} thousandths of a point a tick",
              game.score("weapons.mana"), 10 * per_tick)
    game = Game(WEAPON["gladius"])
    game.tick(count=10)
    check("mana regen: never over the most", game.score("weapons.mana"), game.score("weapons.mana_max") * MANA_UNIT)

    # --- Mana Steal: a hit that deals damage gives that much mana, once every 3 s
    game = Game(WEAPON["gladius"])
    game.world.set_score(game.player, "weapons.id.manaSteal", 7)
    game.world.set_score(game.player, "weapons.id.manaRegen", -MANA_REGEN)
    game.world.set_score(game.player, "weapons.mana", 0)
    game.mob(0, 2)
    swing(game)
    check("mana steal: a hit that deals damage gives that much mana", (game.score("weapons.mana"), game.score("weapons.msteal_t") > 0), (7 * MANA_UNIT, True))
    swing(game)
    check("mana steal: not again while its wait runs", game.score("weapons.mana"), 7 * MANA_UNIT)
    game.world.set_score(game.player, "weapons.msteal_t", 0)
    swing(game)
    check("mana steal: again once it is over", game.score("weapons.mana"), 14 * MANA_UNIT)
    game = Game(WEAPON["gladius"])
    game.world.set_score(game.player, "weapons.id.manaRegen", -MANA_REGEN)
    game.world.set_score(game.player, "weapons.mana", 0)
    game.mob(0, 2)
    swing(game)
    check("without mana steal: a hit gives nothing", game.score("weapons.mana"), 0)

    # --- Spell Range: the flight of a projectile, how far an ability is aimed, how far around a point it hits
    n = numbers("gladius")
    flight = n["JUDGMENT_LIFE"] * n["JUDGMENT_SPEED"] * PROJECTILE_STEP
    for percent in (0, 30):
        game = play("gladius", "judgment")
        game.world.set_score(game.player, "weapons.id.spellRange", percent)
        game.mob(0, flight + 3, name="beyond")
        game.cast("judgment")
        game.tick(count=1 + EVENTS["gladius_judgment"][0] + 2 * n["JUDGMENT_LIFE"])
        check(f"spell range {percent:+d}%: the hammer of Judgment flies {flight * (100 + percent) / 100:g} blocks: an enemy 3 blocks beyond its own {flight:g}", [name for _, name, _ in named(game.hits())], ["beyond"] * (percent > 0))
        game = play("gladius", "divine_storm")
        game.world.set_score(game.player, "weapons.id.spellRange", percent)
        game.mob(0, n["STORM_REACH"] + 0.8, name="outside")
        game.cast("divine_storm")
        game.tick(count=1 + EVENTS["gladius_storm"][0] + 2)
        check(f"spell range {percent:+d}%: Divine Storm reaches {n['STORM_REACH'] * (100 + percent) / 100:g} blocks around: an enemy at {n['STORM_REACH'] + 0.8:g}", [name for _, name, _ in named(game.hits())], ["outside"] * (percent > 0))
        aimed = numbers("focus")["SMITE_RANGE"]
        game = play("focus", "smite")
        game.world.set_score(game.player, "weapons.id.spellRange", percent)
        game.mob(0, aimed + 3, name="far")
        game.cast("smite")
        game.tick(count=1 + EVENTS["focus_smite"][0] + 2)
        check(f"spell range {percent:+d}%: Smite is aimed {aimed * (100 + percent) / 100:g} blocks far: an enemy at {aimed + 3}", [name for _, name, _ in named(game.hits())], ["far"] * (percent > 0))
    # around a point: the impact of Meteor, the burst of a Fireball, the drag of Whirlpool, the allies Divine Storm heals
    for percent in (0, 30):
        nf = numbers("focus")
        game = ultimate_game("focus", "meteor")
        game.world.set_score(game.player, "weapons.id.spellRange", percent)
        game.mob(0, 12, name="under it")
        game.mob(0, 12 + nf["METEOR_REACH"] + 0.8, name="beyond")
        game.cast("meteor")
        game.tick(count=1 + EVENTS["focus_meteor"][0] + nf["METEOR_FALL"] + 2)
        check(f"spell range {percent:+d}%: the impact of Meteor reaches {nf['METEOR_REACH'] * (100 + percent) / 100:g} blocks: an enemy {nf['METEOR_REACH'] + 0.8:g} blocks beyond the one it falls on",
              amounts(game, "beyond")[:1], [PLAIN["focus"] * nf["METEOR_FACTOR"] // 1000] * (percent > 0))
        game = play("focus", "fireball")
        game.world.set_score(game.player, "weapons.id.spellRange", percent)
        game.mob(0, 8, name="hit"), game.mob(3.6, 8, name="aside")
        game.cast("fireball")
        game.tick(count=lands(1 + EVENTS["focus_fireball"][0], 8, nf["FIREBALL_SPEED"]) + 2)
        check(f"spell range {percent:+d}%: the burst of a Fireball reaches {nf['FIREBALL_BURST'] * (100 + percent) / 100:g} blocks: an enemy 3.6 blocks from the one it hits",
              sorted({name for _, name, _ in named(game.hits())}), ["aside", "hit"] if percent else ["hit"])
        nh = numbers("hasta")
        game = play("hasta", "whirlpool")
        game.world.set_score(game.player, "weapons.id.spellRange", percent)
        game.mob(0, 8, name="aimed at")
        pulled = game.mob(nh["POOL_REACH"] + 0.5, 8, name="aside")
        game.cast("whirlpool")
        game.tick(count=1 + EVENTS["hasta_pool"][0] + 3)
        check(f"spell range {percent:+d}%: Whirlpool drags the enemies {nh['POOL_REACH'] * (100 + percent) / 100:g} blocks around: one at {nh['POOL_REACH'] + 0.5:g}", Game.motion(pulled) is not None, percent > 0)
        game = play("gladius", "divine_storm")
        game.world.set_score(game.player, "weapons.id.spellRange", percent)
        friend = game.ally(0, n["STORM_REACH"] + 0.8, max_hp=10000, hp=1000)
        game.cast("divine_storm")
        game.tick(count=1 + EVENTS["gladius_storm"][0] + 2)
        check(f"spell range {percent:+d}%: Divine Storm heals the allies {n['STORM_REACH'] * (100 + percent) / 100:g} blocks around: one at {n['STORM_REACH'] + 0.8:g}",
              game.score("weapons.hp", friend) > 1000, percent > 0)
    game = play("gladius", "divine_storm")
    game.world.set_score(game.player, "weapons.id.spellRange", 500)
    game.mob(0, n["STORM_REACH"] * SPELL_RANGE_MOST / 100 + 0.5, name="outside")
    game.cast("divine_storm")
    game.tick(count=1 + EVENTS["gladius_storm"][0] + 2)
    check(f"spell range: never more than {SPELL_RANGE_MOST}% of what is written", game.hits(), [])
    game = play("gladius", "divine_storm")
    game.world.set_score(game.player, "weapons.id.spellRange", 12)
    game.world.set_score(game.player, "weapons.range_more", 20)  # as a node does in its each_tick hook
    game.world.run("weapons:ability/range", game.context())
    check("spell range: what a node adds (weapons.range_more) is added to it", game.world.score("#range", "weapons.calc"), 132)
    game.tick()
    check("spell range: what a node added is gone on the next tick, unless the node adds it again", game.score("weapons.range_more"), 0)

    # --- Spell Duration: what an ability leaves to stay (kind(), lasting) stays longer; a flight does not change
    n = numbers("focus")
    blessed = 1 + EVENTS["focus_sanctuary"][0]
    for percent, share in ((0, 100), (25, 125), (-90, SPELL_DURATION_LEAST)):
        game = play("focus", "sanctuary")
        game.world.set_score(game.player, "weapons.id.spellDuration", percent)
        friend = game.ally(1, 1, max_hp=10000, hp=1000)
        game.cast("sanctuary")
        game.tick(count=blessed + n["SANCTUARY_TICKS"] * share // 100 - 2)
        still = len(things(game, "weapons.thing"))
        game.tick(count=4)
        seconds = n["SANCTUARY_TICKS"] * share // 100 // 20
        check(f"spell duration {percent:+d}%: a Sanctuary stays {share}% of its 8 s, and heals each second of them",
              (still, things(game, "weapons.thing"), game.score("weapons.hp", friend)), (1, [], 1000 + seconds * 300))
    flown = []
    for percent in (0, 50):
        game = play("focus", "arcane_orb")
        game.world.set_score(game.player, "weapons.id.spellDuration", percent)
        game.cast("arcane_orb")
        game.tick(count=1 + EVENTS["focus_orb"][0] + n["ORB_TICKS"] - 2)
        flown.append(len(things(game, "weapons.thing")))
        game.tick(count=4)
        flown.append(len(things(game, "weapons.thing")))
    check("spell duration: a flight is no stay: the Arcane Orb flies as long with +50%", flown, [1, 0, 1, 0])

    # --- Spell Homing: a projectile of an ability curves to the enemy nearest to its way
    for percent, struck in ((0, []), (60, ["aside"])):
        game = play("gladius", "judgment")
        game.world.set_score(game.player, "weapons.id.spellHoming", percent)
        game.mob(2, 10, name="aside")
        game.cast("judgment")
        game.tick(count=1 + EVENTS["gladius_judgment"][0] + 12)
        check(f"spell homing {percent:+d}%: the hammer of Judgment thrown 2 blocks beside an enemy 10 blocks away " + ("curves to it" if struck else "flies past it"),
              [name for _, name, _ in named(game.hits())], struck)
    game = play("gladius", "judgment")
    game.world.set_score(game.player, "weapons.id.spellHoming", 500)
    game.cast("judgment")
    game.tick(count=1 + EVENTS["gladius_judgment"][0])
    check(f"spell homing: never more than {SPELL_HOMING_MOST}%", [game.world.score(e, "weapons.p.curve") for e in things(game, "weapons.projectile")], [SPELL_HOMING_MOST])
    straight = {}
    for category, key in (("telum", "piercing_shot"), ("hasta", "skewer")):
        game = ultimate_game(category, key) if key in ULTIMATES[category] else play(category, key)
        game.world.set_score(game.player, "weapons.id.spellHoming", SPELL_HOMING_MOST)
        game.mob(2, 10, name="aside")
        game.cast(key)
        game.tick(count=30)
        straight[key] = [name for _, name, _ in named(game.hits())]
    check(f"spell homing {SPELL_HOMING_MOST}%: the shots that fly straight through what they hit (Piercing Shot, Skewer) still fly past an enemy 2 blocks beside their way", straight, {"piercing_shot": [], "skewer": []})
    landed = []
    for percent in (0, 60):
        game = play("hasta", "wildfire_trap")
        game.world.set_score(game.player, "weapons.id.spellHoming", percent)
        game.mob(4, 6, name="aside")
        game.cast("wildfire_trap")
        game.tick(count=45)
        landed.append([tuple(round(value, 3) for value in e.pos) for e in things(game, "weapons.thing")])
    check("spell homing: what is thrown to lie where it lands (a trap) does not curve", (len(landed[0]), landed[1]), (1, landed[0]))
    game = play("focus", "arcane_missiles")
    game.world.set_score(game.player, "weapons.id.spellHoming", 60)
    game.mob(0, 12, name="sought")
    game.cast("arcane_missiles")
    game.tick(count=2)
    seeking = [(game.world.score(e, "weapons.p.home") or 0) > 0 for e in things(game, "weapons.projectile")]
    check("spell homing: a missile that seeks an enemy keeps to it, with no curve of its own",
          (len(seeking) > 0, all(seeking), [game.world.score(e, "weapons.p.curve") or 0 for e in things(game, "weapons.projectile")]), (True, True, [0] * len(seeking)))

    # --- Spell Efficiency: what an ability heals, and how hard it pushes or drags, by the efficiency of who cast it
    n = numbers("focus")
    for percent in (0, 50):
        game = play("focus", "sanctuary")
        game.world.set_score(game.player, "weapons.id.spellEfficiency", percent)
        friend = game.ally(1, 1, max_hp=10000, hp=1000)
        game.world.set_score(friend, "weapons.id.spellEfficiency", 80)  # the efficiency of who is healed does not count
        game.cast("sanctuary")
        game.tick(count=1 + EVENTS["focus_sanctuary"][0] + 25)
        check(f"spell efficiency {percent:+d}% of who blessed a Sanctuary: an ally in it heals {n['SANCTUARY_HEAL'] * (100 + percent) / 100:g}% of their max health in a second",
              game.score("weapons.hp", friend), 1000 + 10000 * n["SANCTUARY_HEAL"] * (100 + percent) // 10000)
        game = ultimate_game("focus", "divine_hymn")
        game.world.set_score(game.player, "weapons.id.spellEfficiency", percent)
        game.world.set_score(game.player, "weapons.hp", 1)
        game.cast("divine_hymn")
        game.tick(count=3)
        check(f"spell efficiency {percent:+d}%: the first verse of a Divine Hymn heals its singer {n['HYMN_HEAL'] * (100 + percent) / 100:g}% of their max health",
              game.score("weapons.hp"), 1 + game.score("weapons.max_hp") * n["HYMN_HEAL"] * (100 + percent) // 10000)
    n = numbers("gravis")
    thrown = []
    for percent in (0, 50):
        game = play("gravis", "intimidating_cry")
        game.world.set_score(game.player, "weapons.id.spellEfficiency", percent)
        front = game.mob(0, 2.5, name="front")
        game.cast("intimidating_cry")
        game.tick(count=1 + EVENTS["gravis_cry"][0])
        thrown.append(Game.motion(front))
    check("spell efficiency: Intimidating Cry throws an enemy back and up", (thrown[0][1] > 0, thrown[0][2] > 0), (True, True))
    near("spell efficiency +50%: Intimidating Cry throws it back half as hard again, and as much higher", thrown[1], [value * 1.5 for value in thrown[0]], 0.002)
    n = numbers("hasta")
    pulled = []
    for percent in (0, 50):
        game = play("hasta", "whirlpool")
        game.world.set_score(game.player, "weapons.id.spellEfficiency", percent)
        caught = game.mob(1.5, n["POOL_RANGE"], name="caught")
        game.cast("whirlpool")
        game.tick(count=1 + EVENTS["hasta_pool"][0] + 2)
        pulled.append(Game.motion(caught))
    check("spell efficiency: a Whirlpool drags an enemy in it", pulled[0] is not None and pulled[0][0] != 0, True)
    near("spell efficiency +50%: a Whirlpool drags it half as hard again", pulled[1], [value * 1.5 for value in pulled[0]], 0.002)
    game = play("hasta", "death_grip")
    game.world.set_score(game.player, "weapons.id.spellEfficiency", 50)
    gripped = game.mob(0, 8, name="gripped")
    game.cast("death_grip")
    game.tick(count=1 + EVENTS["hasta_grip"][0] + 1)
    hard = Game.motion(gripped)
    game = play("hasta", "death_grip")
    gripped = game.mob(0, 8, name="gripped")
    game.cast("death_grip")
    game.tick(count=1 + EVENTS["hasta_grip"][0] + 1)
    check("spell efficiency: a pull that must land on a point (Death Grip) is as written", hard, Game.motion(gripped))

    # --- Life Steal: a hit that deals damage heals that much health, once every 3 s
    game = Game(WEAPON["gladius"])
    game.world.set_score(game.player, "weapons.id.lifeSteal", 40)
    game.world.set_score(game.player, "weapons.hp", 100)
    game.mob(0, 2)
    swing(game)
    check("life steal: a hit that deals damage heals the player that much", (game.score("weapons.hp"), game.score("weapons.steal_t")), (140, LIFE_STEAL_EVERY))
    swing(game)
    check("life steal: not again while its wait runs", game.score("weapons.hp"), 140)
    game.world.set_score(game.player, "weapons.steal_t", 0)
    swing(game)
    check("life steal: again once it is over", game.score("weapons.hp"), 180)
    game = Game(WEAPON["gladius"])
    game.world.set_score(game.player, "weapons.hp", 100)
    game.mob(0, 2)
    swing(game)
    check("without life steal: a hit heals nothing", game.score("weapons.hp"), 100)

    # --- Health Regen: every HEALTH_REGEN_EVERY ticks, the raw one × (1 + the % one)
    for raw, percent, healed in ((50, 0, 50), (50, 20, 60), (0, 80, 0)):
        game = Game(WEAPON["gladius"])
        game.world.set_score(game.player, "weapons.id.healthRegenRaw", raw)
        game.world.set_score(game.player, "weapons.id.healthRegen", percent)
        game.world.set_score(game.player, "weapons.hp", 100)
        for _ in range(HEALTH_REGEN_EVERY - 1):
            game.world.run("weapons:health/regen", game.context())
        before = game.score("weapons.hp")
        game.world.run("weapons:health/regen", game.context())
        check(f"health regen {raw} raw, {percent:+d}%: {healed} health every {HEALTH_REGEN_EVERY} ticks, nothing before", (before, game.score("weapons.hp")), (100, 100 + healed))

    # --- the max health changes: the health keeps its share; back from death it is full
    def lived(game, seen=True):
        """The health of the player on a tick (weapons:tick runs these as each player). The
        model does not lower the hearts of a player: `seen` takes the hearts it has as the ones
        last seen, so that the hearts of the game heal nothing."""
        if seen:
            game.world.set_score(game.player, "weapons.health_seen", round(game.player.health * 100))
        game.world.run("weapons:player/check", game.context())
        game.world.run("weapons:health/player", game.context())

    game = Game(WEAPON["gladius"])
    lived(game)
    most = game.score("weapons.max_hp")
    game.world.set_score(game.player, "weapons.hp", most // 2)
    shares = []
    for changed in (most * 8 // 10, most):
        game.world.set_score(game.player, "weapons.max_hp", changed)
        lived(game)
        shares.append(game.score("weapons.hp"))
    lower = most * 8 // 10
    kept = (most // 2 * lower + most // 2) // most  # the share, rounded
    check("the max health goes down by a fifth (an item put away) and back: the health keeps its share of it, and gets back what it lost",
          shares, [kept, (kept * most + lower // 2) // lower])
    game = Game(WEAPON["gladius"])
    game.world.set_score(game.player, "weapons.id.healingEfficiency", -50)
    lived(game)
    game.world.set_score(game.player, "weapons.hp", 0)
    game.world.set_score(game.player, "weapons.health_seen", 0)  # as weapons:health/die leaves them
    lived(game, seen=False)
    check("back from death the health is full: a fresh start, no heal (Healing Efficiency -50% changes nothing)", game.score("weapons.hp"), game.score("weapons.max_hp"))

    # --- enchantments: what does something where; Sharpness and Power are one bonus; a fire is not shortened
    game = Game(WEAPON["gladius"])
    acting = {}
    for kind, name in (("weapon", "sharpness"), ("weapon", "fire_aspect"), ("weapon", "looting"), ("weapon", "protection"), ("helmet", "respiration"), ("boots", "respiration"),
                       ("helmet", "feather_falling"), ("chestplate", "thorns"), ("leggings", "unbreaking"), ("chestplate", "sharpness")):
        game.world.run("weapons:enchantment/acts", game.context(), arguments=snbt(f'{{kind: "{kind}", enchantment: "{name}"}}'))
        acting[f"{name} on {kind}"] = game.world.score("#acts", "weapons.calc")
    check("enchantments that do something: on a weapon what the pack reads; on an armour piece the protections (any piece) and the game's own where the piece is worn, never Unbreaking",
          acting, {"sharpness on weapon": 1, "fire_aspect on weapon": 1, "looting on weapon": 0, "protection on weapon": 0, "respiration on helmet": 1, "respiration on boots": 0,
                   "feather_falling on helmet": 1, "thorns on chestplate": 1, "unbreaking on leggings": 0, "sharpness on chestplate": 0})
    game.world.set_score(game.player, "weapons.enchantment.sharpness", 3)
    game.world.set_score(game.player, "weapons.enchantment.power", 5)
    game.world.run("weapons:combat/inputs/player", game.context())
    check("sharpness 3 and power 5 on one weapon: one bonus, the higher level", game.world.score("#in.sharp", "weapons.calc"), 5)
    game = Game(WEAPON["gladius"])
    game.world.set_score(game.player, "weapons.enchantment.fire_aspect", 1)
    burning, fresh = game.mob(0, 2, name="burning"), game.mob(-0.8, 2, name="fresh")
    burning.nbt.put("Fire", snbt("{Fire:300s}").get("Fire"))
    swing(game)
    check("fire aspect 1: an enemy catches fire for 4 s; one that burns longer already is not shortened",
          (bool(named(game.hits())), str(fresh.nbt.get("Fire")), str(burning.nbt.get("Fire"))), (True, "80s", "300s"))

    # --- Sharpness and Power on the main attack only; a hit of an ability is a share of the
    # weapon's damage per second: the hit × the pace of the weapon's own attack speed
    n = numbers("gladius")
    sundered = PACED["gladius"] * n["SUNDER_FACTOR"] // 1000
    struck = []
    for sharpness in (0, 4):
        game = play("gladius", "sunder")
        game.world.set_score(game.player, "weapons.enchantment.sharpness", sharpness)
        game.mob(0, 2, name="struck")
        swing(game)
        game.cast("sunder")
        game.tick(count=1 + EVENTS["gladius_sunder"][0] + 2)
        struck.append(amounts(game, "struck"))
    check("sharpness 4: the main attack deals 20% more, an ability (Sunder) no more", struck,
          [[PLAIN["gladius"], sundered], [PLAIN["gladius"] * (1000 + 4 * SHARPNESS_PER_LEVEL) // 1000, sundered]])
    paced = []
    for tier in (0, 3, 6):
        game = play("gladius", "sunder")
        game.world.set_score(game.player, "weapons.speed_tier", tier)
        game.world.set_score(game.player, "weapons.id.rawAttackSpeed", 2)
        game.mob(0, 2, name="struck")
        game.cast("sunder")
        game.tick(count=1 + EVENTS["gladius_sunder"][0] + 2)
        paced.append(amounts(game, "struck"))
    check("an ability is a share of the weapon's damage per second: Sunder's 200% of the hit × the pace of a Super Slow, a Normal and a Super Fast weapon (0.256, 1, 2); the Attack Speed sub effect changes nothing",
          paced, [[PLAIN["gladius"] * ability_pace(tier) // 1000 * n["SUNDER_FACTOR"] // 1000] for tier in (0, 3, 6)])

    # --- damage taken: the Defence skill points, the protections and the element Defence
    # multiply, each within its bound (docs/armour)
    fire = HIT_ELEMENTS.index("fire") + 1
    cases = ((0, 0, 0), (0, 20, 0), (50, 20, 0), (50, 20, 30), (0, 20, 90), (0, 0, -50))
    taken = []
    for points, levels, defence in cases:
        game = Game(WEAPON["gladius"])
        attacker = game.mob(0, 2)
        game.world.set_score(game.player, "weapons.hp", 1000)
        game.world.set_score(game.player, "weapons.reduction", SKILL_PASSIVE["defence"] * points)
        game.world.set_score(game.player, "weapons.protection.protection", levels)
        game.world.set_score(game.player, "weapons.id.fireDefence", defence)
        game.world.set_score(game.player, "weapons.hit_element", fire)
        game.world.set_score(game.player, "weapons.wheel.fire", 0)  # the water of the weapon would take 2% off a fire hit
        taken.append(game.hurt(attacker))
    check("damage taken (a hit of 100 of a Fire enemy): Protection X on two pieces leaves 20%; 50 Defence points then 18%; 30% Fire Defence then 12.6%; a 90% Fire Defence counts 80% and the three leave 10% at least; -50% Fire Defence takes 50% more",
          taken, [damage_taken(40, points, levels, defence) for points, levels, defence in cases])
    check("damage taken: the numbers of those cases", taken, [100, 20, 18, 12, 10, 150])

    # --- heals for allies go through a thin wall, not a thick one
    n = numbers("gladius")
    healed = []
    for thick in (1, 2):
        game = play("gladius", "divine_storm")
        for x in range(-1, 2):
            for y in range(64, 68):
                for z in range(2, 2 + thick):
                    game.world.blocks[(x, y, z)] = STONE
        friend = game.ally(0, 4.5, max_hp=1000, hp=500)
        game.cast("divine_storm")
        game.tick(count=1 + EVENTS["gladius_storm"][0] + 2)
        healed.append(game.score("weapons.hp", friend))
    check("divine storm heals an ally behind a wall one block thick, not behind one two blocks thick", healed, [500 + 1000 * n["STORM_HEAL"] // 100, 500])

    # --- what shows an area is drawn as far as the area reaches: the ring of Divine Storm,
    # the ground the blow of Thunderclap heaves
    rings, spread = [], []
    for percent in (0, 100):
        game = play("gladius", "divine_storm")
        game.world.set_score(game.player, "weapons.id.spellRange", percent)
        game.cast("divine_storm")
        game.tick(count=1 + EVENTS["gladius_storm"][0])
        rings.append([pose(e.nbt.getCompoundOrEmpty("transformation"))[2][0] for e, _ in effects_made(game) if model_of(e) == "weapons:vfx/ring_gold_ground"])
        game = play("gravis", "thunderclap")
        lay(game)
        game.world.set_score(game.player, "weapons.id.spellRange", percent)
        game.cast("thunderclap")
        game.tick(count=1 + EVENTS["gravis_clap"][0] + 2)
        spread.append(max(math.hypot(x, z) for x, _, z in raised(game)))
    check("spell range +100%: the ring of Divine Storm is drawn twice as wide", rings, [[10.0], [20.0]])
    check("spell range +100%: the ground the blow of Thunderclap heaves reaches further (a crater of 2 blocks, then of 4)", (spread[0] < 3, spread[1] >= 3), (True, True))

    # --- Sunder: 25% more damage from every source, more with Spell Efficiency
    for percent in (0, 50):
        game = play("gladius", "sunder")
        game.world.set_score(game.player, "weapons.id.spellEfficiency", percent)
        prey = game.mob(0, 2, name="prey")
        game.cast("sunder")
        game.tick(count=1 + EVENTS["gladius_sunder"][0] + 2)
        more = boosted(n["SUNDER_TAKEN"], 100 + percent)
        prey.health -= 4.0  # health lost to something outside the pack: the fire, a fall, a mob
        game.tick(count=2)
        lost = amounts(game, "prey")[1:]
        game.tick(count=40)
        swing(game)
        check(f"sunder, spell efficiency {percent:+d}%: 4 points of health lost to the game cost {(more - 1000) / 10:g}% of them more on the next tick; a hit of the pack {more / 10:g}% of itself, once",
              (lost, amounts(game, "prey")[2:]), ([4000 * (more - 1000) // 1000 * HEALTH_SCALE // 1000], [PLAIN["gladius"] * more // 1000]))

    # --- the boosts and shields of the abilities grow with Spell Efficiency
    shelter = []
    for percent in (0, 50):
        game = play("gladius", "consecration")
        game.world.set_score(game.player, "weapons.id.spellEfficiency", percent)
        attacker = game.mob(0, 2)
        game.cast("consecration")
        game.tick(count=1 + EVENTS["gladius_consecrate"][0] + 3)
        shelter.append(game.hurt(attacker))
    check("spell efficiency +50%: Consecration's 15% less taken is 22.5% less", shelter, [100 * boosted(n["CONSECRATION_TAKEN"], 100 + percent) // 1000 for percent in (0, 50)])
    ng = numbers("gravis")
    unbroken = []
    for percent in (0, 50, 100):
        game = ultimate_game("gravis", "unbreakable")
        game.world.set_score(game.player, "weapons.id.spellEfficiency", percent)
        attacker = game.mob(0, 2)
        game.cast("unbreakable")
        game.tick(count=1 + EVENTS["gravis_unbreakable"][0] + 2)
        unbroken.append(game.hurt(attacker))
    check("spell efficiency: Unbreakable's 60% less taken is 90% less at +50%, and never more (a shield leaves 10% of a hit)", unbroken, [40, 10, 10])

    # --- Spell Duration: the harrying of Hawk Strike, the rain of Blast Rain, the blades of
    # Umbral Blades last longer too
    na, nt = numbers("acies"), numbers("telum")
    cuts = []
    for percent in (0, 50):
        game = play("acies", "umbral_blades")
        game.world.set_score(game.player, "weapons.id.spellDuration", percent)
        game.mob(1, 1, name="close")
        game.cast("umbral_blades")
        game.tick(count=1 + EVENTS["acies_umbral"][0] + na["UMBRAL_TICKS"] * 2)
        cuts.append((len(amounts(game, "close")), [e for e in game.world.entities if "weapons.umbral" in e.tags]))
    check("spell duration +50%: Umbral Blades cut 18 times instead of 12, and their blades go after the last", cuts,
          [(na["UMBRAL_TICKS"] // na["UMBRAL_EVERY"], []), (na["UMBRAL_TICKS"] * 3 // 2 // na["UMBRAL_EVERY"], [])])
    rains = []
    for percent in (0, 50):
        game = ultimate_game("telum", "blast_rain")
        game.world.set_score(game.player, "weapons.id.spellDuration", percent)
        game.cast("blast_rain")
        game.tick(count=1 + EVENTS["telum_rain"][0] + nt["RAIN_COUNT"] * nt["RAIN_EVERY"] * 2)
        rains.append(len([1 for e, _ in effects_made(game) if model_of(e) == "weapons:vfx/burst_fire_board"]))
    check("spell duration +50%: Blast Rain falls 30 times instead of 20", rains, [nt["RAIN_COUNT"], nt["RAIN_COUNT"] * 3 // 2])
    harried = []
    for percent in (0, 50):
        game = play("telum", "hawk_strike")
        game.world.set_score(game.player, "weapons.id.spellDuration", percent)
        prey = game.mob(0, 8, name="prey")
        game.cast("hawk_strike")
        game.tick(count=60)
        harried.append(game.score("weapons.a.harried", prey))
    check("spell duration +50%: Hawk Strike harries its prey half as long again", harried[1] - harried[0], nt["HARRY_TICKS"] // 2)


# =============================================================== the palettes of the styles
def palette_of(model):
    """The palette of an effect, from the name of its item model: <sprite>_<palette>_<kind> for
    a sprite, weapons:thing/<name>_<palette> for a 3D model drawn in greys; None for a 3D model
    with colours of its own."""
    parts = model.split("_")
    if model.startswith("weapons:thing/"):
        return parts[-1] if parts[-1] in PALETTES else None
    return parts[-2] if len(parts) > 2 and parts[-2] in PALETTES else None


def palettes():
    """Every effect an ability or an ultimate shows is in the palette of its style
    (landryl/palette.py STYLE_PALETTES): cast with enemies around, its effects until it is over
    (the sprites and the 3D models a palette colours: the other 3D models have their own colours)."""
    for category in WEAPON:
        text = (ROOT / f"definitions/tree_{category}.bolt").read_text(encoding="utf-8")
        style = None
        styles = {}
        for line in text.splitlines():
            found = re.search(r'style\("([^"]+)"', line)
            if found:
                style = found.group(1)
            node = re.search(r'(?:ability|ultimate)\("([^"]+)"', line)
            if node and style:
                styles[re.sub(r"[^a-z0-9]+", "_", node.group(1).lower()).strip("_")] = style
        for key in [*ABILITIES[category], *ULTIMATES[category]]:
            game = play(category, key)
            for right, ahead in ((0, 3), (2, 5), (-2, 6), (0, 9)):
                game.mob(right, ahead)
            game.cast(key, test=True)
            game.tick(count=200)
            used = sorted({palette_of(model) for model in models(game)} - {None})
            wanted = STYLE_PALETTES[styles[key]]
            check(f"palettes: {category} {key} ({styles[key]}) shows its effects in {wanted}", [palette for palette in used if palette != wanted], [])


# =============================================================== the HUD
def hud():
    """The line of the HUD (module weapons:hud) for what the player can cast, laid out as the
    game lays out the font weapons:hud (landryl/hud.py): which glyph is where, in which colour."""
    import json
    from PIL import Image
    from game import jvm

    font = json.loads((jvm.RESOURCE_PACK / "assets/weapons/font/hud.json").read_text(encoding="utf-8"))
    advances, names = {}, {}
    for provider in font["providers"]:
        if provider["type"] == "space":
            advances.update({char: float(value) for char, value in provider["advances"].items()})
            continue
        image = Image.open(jvm.RESOURCE_PACK / f"assets/weapons/textures/{provider['file'].removeprefix('weapons:')}").convert("RGBA")
        used = max(x for x in range(image.width) if any(image.getpixel((x, y))[3] for y in range(image.height))) + 1
        advances[provider["chars"][0]] = round(used * provider["height"] / image.height) + 1  # the game's BitmapProvider
        names[provider["chars"][0]] = provider["file"].rsplit("/", 1)[1].removesuffix(".png")

    def line(game, function):
        """(glyph, where it starts, colour) of every glyph of the line, and its whole width."""
        shown = []

        def show(world, context):
            parts = world.storage["weapons:hud"].getListOrEmpty("line")
            shown.append([(str(parts.getCompoundOrEmpty(i).getStringOr("text", "")), str(parts.getCompoundOrEmpty(i).getStringOr("color", "")).upper()) for i in range(parts.size())])

        game.world.stubs["weapons:hud/show"] = show
        game.world.stubs["weapons:hud/add"] = None
        game.world.run(function, game.context())
        glyphs, pen = [], 0.0
        for text, colour in shown[-1]:
            for char in text:
                if char in names:
                    glyphs.append((names[char], int(pen), colour))
                pen += advances[char]
        return glyphs, pen

    def coloured(parts):
        return [(name, x, READY) for name, x in parts]

    def bar_glyphs(health, mana):
        """The glyphs of the two bars at a fill each (0 to BAR_LENGTH), in order: the back,
        the segments of the set bits of the colour each laid after the last, the tip over the
        colour's last pixel when the bar is neither empty nor full, the frame."""
        parts = [("health_track", BAR_LEFT)] + fill_parts("health", health, BAR_LEFT, BAR_BITS)
        if 0 < health < BAR_LENGTH:
            parts.append(("health_tip", BAR_LEFT + health - 1))
        parts.append(("health_frame", BAR_LEFT))
        parts += [("mana_track", BAR_LEFT)] + fill_parts("mana", mana, BAR_LEFT, BAR_BITS)
        if 0 < mana < BAR_LENGTH:
            parts.append(("mana_tip", BAR_LEFT + mana - 1))
        parts.append(("mana_frame", BAR_LEFT))
        return coloured(parts)

    check("hud: the super's line and the two bars end on the HUD's right edge", (LINE_X + SUPER_STEPS, BAR_LEFT + BAR_LENGTH), (HUD_WIDTH, HUD_WIDTH))
    # the frame of the super's line: its pieces end to end from the line's start, after the
    # line's colour (over it) and before the diamond (under it)
    frame = [(f"line_frame_{index}", LINE_X + start) for index, start in enumerate(FRAME_STARTS)]
    keys = ABILITIES["acies"][:3]
    ultimate = ULTIMATES["acies"][0]
    game = Game("test_acies", nodes=[keys[0], keys[1], ultimate], ultimate=1)
    cooldown = ability_cooldown("acies", "puncture", node_cost("acies", "Puncture"))
    game.world.set_score(game.player, "weapons.super", SUPER_FULL // 2)
    game.world.set_score(game.player, "weapons.hp", game.score("weapons.max_hp"))
    game.world.set_score(game.player, f"weapons.cd.acies.{keys[0]}", cooldown // 3)
    for slot in range(3):
        game.world.set_score(game.player, slot_objective("acies", slot + 1), slot + 1)
    glyphs, width = line(game, "weapons:hud/line/acies")
    red = re.search(r'style\("Assassin", "#(\w+)"', (ROOT / "definitions/tree_acies.bolt").read_text(encoding="utf-8")).group(1).lower()
    wanted = coloured([("line_track", LINE_X)] + fill_parts(f"line_{red}", super_level(SUPER_FULL // 2, SUPER_FULL), LINE_X, LINE_BITS) + frame + [("diamond_empty", 0), (f"ultimate_acies_{ultimate}_dim", 6)])
    wanted += bar_glyphs(BAR_LENGTH, BAR_LENGTH)
    wanted += coloured([
        (f"slot_{red}_{fill_level(cooldown // 3, cooldown)}", 32), (f"icon_acies_{keys[0]}_dim", 34),
        (f"slot_{red}_{FILL_STEPS}", 53), (f"icon_acies_{keys[1]}_bright", 55),
        (f"slot_{red}_0", 74), (f"icon_acies_{keys[2]}_dim", 76)])
    check("hud: the super half full in the colour of the ultimate's style with the line's frame over it, the diamond see-through, the health and the mana bars full; an ability cooling down, one ready, one not unlocked", glyphs, wanted)
    check("hud: the line is as wide as the shader expects", width, HUD_WIDTH)
    game.world.set_score(game.player, "weapons.super", SUPER_FULL)
    glyphs, width = line(game, "weapons:hud/line/acies")
    full_line = ["line_track"] + [name for name, _ in fill_parts(f"line_{red}", SUPER_STEPS, LINE_X, LINE_BITS)] + [name for name, _ in frame]
    check("hud: a full super, the line full to the bars' right end under its frame, the diamond in the colour, the ultimate bright", ([name for name, _, _ in glyphs[:len(full_line) + 2]], width),
          (full_line + [f"diamond_{red}", f"ultimate_acies_{ultimate}_bright"], HUD_WIDTH))
    game = Game("test_acies")
    if game.world.tick % 2:
        game.tick()
    game.world.set_score(game.player, "weapons.pid", 7)
    # a player whose mana and health scores are unset (weapons:player/passives and
    # weapons:health/player set them): the HUD draws both bars empty
    for unset in (MANA, MANA_MAX, "weapons.hp"):
        game.world.objective(unset).pop(game.world.key(game.player), None)
    glyphs, width = line(game, "weapons:hud/player")
    empty_bars = [("health_track", BAR_LEFT), ("health_frame", BAR_LEFT), ("mana_track", BAR_LEFT), ("mana_frame", BAR_LEFT)]
    check("hud: no ultimate in use and the scores of the bars unset: the empty line in its frame, the empty diamond and bars and three empty slots", ([(name, x) for name, x, _ in glyphs], width),
          ([("line_track", 28)] + frame + [("diamond_empty", 0)] + empty_bars + [("slot_empty", 32), ("slot_empty", 53), ("slot_empty", 74)], HUD_WIDTH))

    # a player who holds no weapon of the pack sees the same line: the gold super's line at
    # the super's level, the diamond empty, the bars, three empty slots (weapons:hud/line/none)
    game.world.objective("weapons.attack").pop(game.world.key(game.player), None)
    game.world.set_score(game.player, "weapons.super", SUPER_FULL // 2)
    glyphs, width = line(game, "weapons:hud/player")
    gold = [(name, x) for name, x in fill_parts("line_ffc440", super_level(SUPER_FULL // 2, SUPER_FULL), LINE_X, LINE_BITS)]
    check("hud: no weapon of the pack in the hand: the gold line at the super's level, the diamond empty, the bars, three empty slots", ([(name, x) for name, x, _ in glyphs], width),
          ([("line_track", 28)] + gold + frame + [("diamond_empty", 0)] + empty_bars + [("slot_empty", 32), ("slot_empty", 53), ("slot_empty", 74)], HUD_WIDTH))

    # the mana bar at every fill it can show: the most set but the mana unset, then every
    # pixel from empty to full, then more mana than the most (clamped to full)
    game = Game("test_acies")
    most = 150
    game.world.objective(MANA).pop(game.world.key(game.player), None)
    game.world.set_score(game.player, MANA_MAX, most)

    def bar_names(kind, level):
        """The glyphs of one bar at a fill: the back, the colour, the tip only when the bar
        is neither empty nor full, the frame."""
        names = [f"{kind}_track"] + [name for name, _ in fill_parts(kind, level, 0, BAR_BITS)]
        if 0 < level < BAR_LENGTH:
            names.append(f"{kind}_tip")
        return names + [f"{kind}_frame"]

    fills = []
    glyphs, width = line(game, "weapons:hud/line/acies")
    fills.append(([name for name, _, _ in glyphs if name.startswith("mana_")], width))
    for level in range(BAR_LENGTH + 1):
        mana = -(-level * most * MANA_UNIT // BAR_LENGTH)  # the least mana that reaches the level
        assert mana_level(mana, most) == level
        game.world.set_score(game.player, MANA, mana)
        glyphs, width = line(game, "weapons:hud/line/acies")
        fills.append(([name for name, _, _ in glyphs if name.startswith("mana_")], width))
    game.world.set_score(game.player, MANA, 2 * most * MANA_UNIT)
    glyphs, width = line(game, "weapons:hud/line/acies")
    fills.append(([name for name, _, _ in glyphs if name.startswith("mana_")], width))
    wanted = [(bar_names("mana", 0), HUD_WIDTH)]
    for level in range(BAR_LENGTH + 1):
        wanted.append((bar_names("mana", level), HUD_WIDTH))
    wanted.append((bar_names("mana", BAR_LENGTH), HUD_WIDTH))
    check("hud: the mana bar at every fill (unset, empty, each pixel, full, more than the most), the tip exactly when the bar is neither empty nor full, the line always as wide as the shader expects", fills, wanted)

    # the health bar the same way: weapons.hp out of weapons.max_hp, in points
    game.world.set_score(game.player, "weapons.max_hp", 400)
    game.world.objective("weapons.hp").pop(game.world.key(game.player), None)
    fills = []
    glyphs, width = line(game, "weapons:hud/line/acies")
    fills.append(([name for name, _, _ in glyphs if name.startswith("health_")], width))
    for level in range(BAR_LENGTH + 1):
        hp = -(-level * 400 // BAR_LENGTH)  # the least health that reaches the level
        assert health_level(hp, 400) == level
        game.world.set_score(game.player, "weapons.hp", hp)
        glyphs, width = line(game, "weapons:hud/line/acies")
        fills.append(([name for name, _, _ in glyphs if name.startswith("health_")], width))
    game.world.set_score(game.player, "weapons.hp", 800)
    glyphs, width = line(game, "weapons:hud/line/acies")
    fills.append(([name for name, _, _ in glyphs if name.startswith("health_")], width))
    wanted = [(bar_names("health", 0), HUD_WIDTH)]
    for level in range(BAR_LENGTH + 1):
        wanted.append((bar_names("health", level), HUD_WIDTH))
    wanted.append((bar_names("health", BAR_LENGTH), HUD_WIDTH))
    check("hud: the health bar at every fill (unset, empty, each pixel, full, more than the most), the tip exactly when the bar is neither empty nor full, the line always as wide as the shader expects", fills, wanted)

    # a living player is never shown an empty bar: 1 point of a large pool is still one pixel
    assert health_level(1, 400) == 1
    game.world.set_score(game.player, "weapons.hp", 1)
    glyphs, width = line(game, "weapons:hud/line/acies")
    check("hud: health at 1 point of a large pool still draws one pixel of colour", ([name for name, _, _ in glyphs if name.startswith("health_")], width), (bar_names("health", 1), HUD_WIDTH))

    # a slot whose ability cannot be paid (weapons.mana_short.<slot> at 1): off cooldown the
    # square see-through with its colour risen to the top, the icon dim and a thin edge in the
    # mana's blue; over a cooldown the same edge and dim icon on the rising square
    game = Game("test_acies", nodes=[keys[0], keys[1]])
    for slot in (1, 2):
        game.world.set_score(game.player, slot_objective("acies", slot), slot)
    game.world.set_score(game.player, mana_short_objective(1), 1)
    glyphs, width = line(game, "weapons:hud/line/acies")
    slots = [(name, x) for name, x, _ in glyphs if 32 <= x < BAR_LEFT]
    check("hud: a slot too dear and off cooldown does not look ready: the short square, the blue edge, the icon dim; the slot beside it stays ready", (slots, width), ([
        (f"slot_{red}_short", 32), ("mana_edge", 32), (f"icon_acies_{keys[0]}_dim", 34),
        (f"slot_{red}_{FILL_STEPS}", 53), (f"icon_acies_{keys[1]}_bright", 55), ("slot_empty", 74)], HUD_WIDTH))
    game.world.set_score(game.player, f"weapons.cd.acies.{keys[0]}", cooldown // 3)
    glyphs, width = line(game, "weapons:hud/line/acies")
    slots = [(name, x) for name, x, _ in glyphs if 32 <= x < BAR_LEFT]
    check("hud: the too-dear edge over a cooldown does not hide it: the colour risen as far as the cooldown went, the edge on top", (slots, width), ([
        (f"slot_{red}_{fill_level(cooldown // 3, cooldown)}", 32), ("mana_edge", 32), (f"icon_acies_{keys[0]}_dim", 34),
        (f"slot_{red}_{FILL_STEPS}", 53), (f"icon_acies_{keys[1]}_bright", 55), ("slot_empty", 74)], HUD_WIDTH))
    game.world.set_score(game.player, mana_short_objective(1), 0)
    game.world.set_score(game.player, f"weapons.cd.acies.{keys[0]}", 0)
    glyphs, width = line(game, "weapons:hud/line/acies")
    slots = [(name, x) for name, x, _ in glyphs if 32 <= x < BAR_LEFT]
    check("hud: the short sign gone, the slot ready again", (slots, width), ([
        (f"slot_{red}_{FILL_STEPS}", 32), (f"icon_acies_{keys[0]}_bright", 34),
        (f"slot_{red}_{FILL_STEPS}", 53), (f"icon_acies_{keys[1]}_bright", 55), ("slot_empty", 74)], HUD_WIDTH))

    # a square whose ability has no cooldown (it costs mana instead: after the mana rule its
    # cooldown score is never set): ready by construction, or the "cannot pay" look, never a
    # fill line
    zero = []
    for category in ABILITIES:
        text = (ROOT / f"definitions/tree_{category}.bolt").read_text(encoding="utf-8")
        costs = {re.sub(r"[^a-z0-9]+", "_", name.lower()).strip("_"): int(cost) for name, cost in re.findall(r'\("([^"]+)", cost=(\d+)', text)}
        for key in ABILITIES[category]:
            if ability_cooldown(category, key, costs[key]) == 0:
                zero.append((category, key))
    if zero:
        category, key = zero[0]
        game = Game(WEAPON[category], nodes=[key])
        game.world.set_score(game.player, slot_objective(category, 1), ability_number(category, key))
        glyphs, width = line(game, f"weapons:hud/line/{category}")
        slots = [(name, x) for name, x, _ in glyphs if 32 <= x < BAR_LEFT]
        check("hud: a square whose ability has no cooldown is ready by construction, with no fill line", (slots[0][0].endswith(f"_{FILL_STEPS}"), slots[0][1], slots[1][0], [name for name, _ in slots if re.fullmatch(r"slot_\w+_[0-8]", name)], width),
              (True, 32, f"icon_{category}_{key}_bright", [], HUD_WIDTH))
        game.world.set_score(game.player, mana_short_objective(1), 1)
        glyphs, width = line(game, f"weapons:hud/line/{category}")
        slots = [(name, x) for name, x, _ in glyphs if 32 <= x < BAR_LEFT]
        check("hud: too dear with no cooldown: the short square, the blue edge, the icon dim, no fill line", (slots[0][0].endswith("_short"), slots[1][0], slots[2][0], [name for name, _ in slots if re.fullmatch(r"slot_\w+_[0-8]", name)], width),
              (True, "mana_edge", f"icon_{category}_{key}_dim", [], HUD_WIDTH))
    else:
        print("hud: no ability without a cooldown in this build: its square has nothing to show yet")


# =============================================================== the ultimates
def ultimates():
    def begun(move):
        """The tick the first function of an ultimate's move runs, cast before tick 1."""
        return 1 + (EVENTS[move][0] if EVENTS[move] else 0)

    def resisted(game):
        """(action, modifier) of every change of an attribute modifier of the player."""
        return [(data[0], data[2]) for _, what, entity, data in game.world.log if what == "attribute" and entity is game.player]

    # --- Death Sentence: marked 8 s, then 40% of the damage dealt to it meanwhile at once
    b, n = PACED["acies"], numbers("acies")
    game = ultimate_game("acies", "death_sentence")
    marked = game.mob(0, 2, name="marked")
    game.cast("death_sentence")
    at = begun("acies_sentence")
    game.tick(count=at)
    check("death sentence: the enemy looked at is marked", icons(game, marked), ["sentenced"])
    swing(game)
    swing(game)
    dealt = sum(amounts(game, "marked"))
    game.tick(count=at + n["SENTENCE_TICKS"] + 3 - game.world.tick)
    check("death sentence: when the mark ends, 40% of what it took meanwhile, at once", amounts(game, "marked")[2:], [dealt * n["SENTENCE_SHARE"] // 1000])
    check("death sentence: the mark is gone", icons(game, marked), [])
    game = ultimate_game("acies", "death_sentence")
    game.cast("death_sentence")
    game.tick(count=at + 1)
    check("death sentence with nobody looked at: the super is given back", game.score("weapons.super"), SUPER_FULL)

    # --- Killing Spree: 3 s from enemy to enemy within 8 blocks, a different one each time, 100%
    game = ultimate_game("acies", "killing_spree")
    game.mob(0, 3, name="a"), game.mob(2, 4, name="b"), game.mob(0, 30, name="far")
    game.cast("killing_spree")
    game.tick(count=n["SPREE_TICKS"] + 10)
    stabbed = named(game.hits())
    check("killing spree: a stab every SPREE_EVERY ticks for 3 s, 100% each", [amount for _, _, amount in stabbed], [b * n["SPREE_FACTOR"] // 1000] * (n["SPREE_TICKS"] // n["SPREE_EVERY"]))
    check("killing spree: never the same enemy twice in a row, never one out of reach", (all(x[1] != y[1] for x, y in zip(stabbed, stabbed[1:])), "far" in [name for _, name, _ in stabbed]), (True, False))
    check("killing spree: the player blinked to them", game.player.pos != (0.5, 64.0, 0.5), True)
    game = ultimate_game("acies", "killing_spree")
    game.cast("killing_spree")
    game.tick(count=3)
    check("killing spree with no enemy within 8 blocks: the super is given back", game.score("weapons.super"), SUPER_FULL)
    # an enemy with no free way for a body to the spot behind it (weapons:move/way) is not
    # chosen for a blink: the reachable one is, every other blink (a new round never starts
    # with the one stabbed last)
    game = ultimate_game("acies", "killing_spree")
    game.mob(0, 4, name="caged"), game.mob(3, 4, name="open")
    for ring_x in (-1, 0, 1):
        for ring_z in (3, 4, 5):
            if ring_x or ring_z != 4:
                game.world.blocks[(ring_x, 64, ring_z)] = "minecraft:oak_fence"
    game.cast("killing_spree")
    game.tick(count=n["SPREE_TICKS"] + 10)
    stabbed = named(game.hits())
    check("killing spree: an enemy fenced in is never chosen; the reachable one is stabbed every other blink",
          [(name, amount) for _, name, amount in stabbed],
          [("open", b * n["SPREE_FACTOR"] // 1000)] * ((n["SPREE_TICKS"] // n["SPREE_EVERY"] + 1) // 2))

    # --- Nightfall: darkness 8 blocks around for 8 s; enemies lose track, first hit on each critical
    game = ultimate_game("acies", "nightfall")
    hunter = game.mob(0, 2, name="hunter")
    hunter.target = game.player
    game.mob(0, n["NIGHT_REACH"] + 2, name="outside").target = game.player
    game.cast("nightfall")
    at = begun("acies_nightfall")
    game.tick(count=at + n["NIGHT_EVERY"])
    check("nightfall: the enemies in the dark that were after the player turn on the dark", sorted({(name, by) for _, name, by in taunts(game)}), [("hunter", "mannequin")])
    swing(game)
    swing(game)
    check("nightfall: the first hit on an enemy in it is a critical hit, the next ones are not", amounts(game, "hunter"), [PLAIN["acies"] * CRIT // 1000, PLAIN["acies"]])
    game.tick(count=at + n["NIGHT_TICKS"] + 2 - game.world.tick)
    check("nightfall: gone after 8 s", [e.type for e in things(game, "weapons.night")], [])

    # --- Bladestorm: 4 s, three times a second 60% within 4 blocks; nothing lets it go before
    b, n = PACED["gladius"], numbers("gladius")
    cuts = len([t for t in range(1, n["BLADESTORM_LIMIT"]) if t % n["BLADESTORM_EVERY"] == 1])
    game = ultimate_game("gladius", "bladestorm")
    game.mob(0, 3, name="close"), game.mob(0, n["BLADESTORM_REACH"] + 1.5, name="out of reach")
    game.cast("bladestorm")
    game.tick(count=n["BLADESTORM_LIMIT"] + 10)
    check("bladestorm: for 4 s, 60% to the enemies within 4 blocks three times a second", [(name, amount) for _, name, amount in named(game.hits())], [("close", b * n["BLADESTORM_FACTOR"] // 1000)] * cuts)
    game = ultimate_game("gladius", "bladestorm")
    game.mob(0, 3, name="close")
    shift(game, ULTIMATE_HOLD)
    shift(game, n["BLADESTORM_LIMIT"] + 10, sneaking=False)
    check("bladestorm cast with Shift, then Shift let go at once: it still lasts its 4 s", [(name, amount) for _, name, amount in named(game.hits())], [("close", b * n["BLADESTORM_FACTOR"] // 1000)] * cuts)

    # --- Avenging Wrath: 10 s, each sweep calls bolts (60%) on the enemies hit, 2% healed each
    game = ultimate_game("gladius", "avenging_wrath")
    top = game.score("weapons.max_hp")
    game.world.set_score(game.player, "weapons.hp", top // 2)
    game.mob(0, 2, name="front")
    game.cast("avenging_wrath")
    game.tick(count=begun("gladius_wrath"))
    swing(game)
    check("avenging wrath: a sweep that hits calls a bolt of 60% on the enemy", amounts(game, "front"), [PLAIN["gladius"], b * n["WRATH_FACTOR"] // 1000])
    near("avenging wrath: the bolt heals 2% of the max health", (game.score("weapons.hp") - top // 2,), (top * n["WRATH_HEAL"] / 100,), 1)
    game.tick(count=n["WRATH_TICKS"])
    swing(game)
    check("avenging wrath: over after 10 s", amounts(game, "front")[2:], [PLAIN["gladius"]])

    # --- Hundred Cuts: 2 s, 8 hits of 50% within 6 blocks, nothing hurts the player
    game = ultimate_game("gladius", "hundred_cuts")
    attacker = game.mob(0, 5, name="in it")
    game.mob(0, n["CUTS_REACH"] + 1.5, name="out of it")
    game.cast("hundred_cuts")
    game.tick(count=10)
    check("hundred cuts: nothing hurts the player meanwhile", game.hurt(attacker), 0)
    game.tick(count=n["CUTS_TICKS"])
    check("hundred cuts: 8 hits of 50% to every enemy within 6 blocks", [(name, amount) for _, name, amount in named(game.hits())], [("in it", b * n["CUTS_FACTOR"] // 1000)] * 8)
    check("hundred cuts: then the player is hurt again", game.hurt(attacker) > 0, True)

    # --- Berserk: 10 s, swings 40% more, 3% healed per enemy hit, 20% more taken
    b, n = PACED["gravis"], numbers("gravis")
    game = ultimate_game("gravis", "berserk")
    top = game.score("weapons.max_hp")
    front = game.mob(0, 2, name="front")
    plain_hurt = game.hurt(front)
    game.world.set_score(game.player, "weapons.hp", top // 2)
    game.cast("berserk")
    game.tick(count=begun("gravis_berserk"))
    swing(game)
    check("berserk: a swing deals 40% more", amounts(game, "front"), [PLAIN["gravis"] * n["BERSERK_DEALT"] // 1000])
    near("berserk: and heals 3% of the max health for the enemy it hit", (game.score("weapons.hp") - top // 2,), (top * n["BERSERK_HEAL"] / 100,), 1)
    check("berserk: the player takes 20% more", game.hurt(front), plain_hurt * n["BERSERK_TAKEN"] // 1000)

    # --- Unbreakable: 8 s, nothing pushes, 60% less taken; then half of what it spared bursts out
    game = ultimate_game("gravis", "unbreakable")
    front = game.mob(0, 3, name="front")
    plain_hurt = game.hurt(front)
    game.cast("unbreakable")
    at = begun("gravis_unbreakable")
    game.tick(count=at)
    taken = [game.hurt(front), game.hurt(front)]
    check("unbreakable: the player takes 60% less", taken, [plain_hurt * n["UNBREAKABLE_TAKEN"] // 1000] * 2)
    check("unbreakable: nothing pushes the player (Knockback Resistance)", resisted(game), [("add", "weapons:unbreakable")])
    game.tick(count=at + n["UNBREAKABLE_TICKS"] + 2 - game.world.tick)
    spared = 2 * (plain_hurt - taken[0])
    check("unbreakable: when it ends, half of what it spared bursts out to the enemies within 5 blocks", amounts(game, "front"), [spared * n["UNBREAKABLE_BURST"] // 1000])
    check("unbreakable: and the player can be pushed again", resisted(game), [("add", "weapons:unbreakable"), ("remove", "weapons:unbreakable")])

    # --- Cataclysm: the ground cracks 8 blocks around, 2 s later 400% to the enemies on the ground
    game = ultimate_game("gravis", "cataclysm")
    game.mob(0, 4, name="on the ground")
    game.mob(0, 6, name="in the air").on_ground = False
    game.mob(0, n["CATACLYSM_REACH"] + 2, name="far")
    game.cast("cataclysm")
    at = begun("gravis_cataclysm")
    game.tick(count=at + n["CATACLYSM_DELAY"] + 2)
    check("cataclysm: 2 s later 400% to every enemy on the ground within 8 blocks", named(game.hits()), [(at + n["CATACLYSM_DELAY"], "on the ground", b * n["CATACLYSM_FACTOR"] // 1000)])

    # --- Skewer: through every enemy for 300%, the last one nailed to the wall behind for 4 s
    b, n = PACED["hasta"], numbers("hasta")
    game = ultimate_game("hasta", "skewer")
    game.mob(0, 4, name="first")
    last = game.mob(0, 8, name="last")
    for height in (64, 65):
        game.world.solid.add((0, height, 12))
    game.cast("skewer")
    game.tick(count=begun("hasta_skewer") + 10)
    check("skewer: 300% to every enemy it goes through", sorted((name, amount) for _, name, amount in named(game.hits())), [("first", b * n["SKEWER_FACTOR"] // 1000), ("last", b * n["SKEWER_FACTOR"] // 1000)])
    check("skewer: the last one is nailed to the wall", 10.5 < last.pos[2] < 12.0, True)
    game.tick(count=n["SKEWER_NAIL"])
    check("skewer: free after 4 s, the spear gone", (things(game, "weapons.thing"), effects(game)), ([], []))
    # what is seen of it: a spear of green light, a streak of light behind it, the spear in the wall
    game = ultimate_game("hasta", "skewer")
    game.mob(0, 8, name="last")
    for height in (64, 65):
        game.world.solid.add((0, height, 12))
    game.cast("skewer")
    game.tick(count=begun("hasta_skewer"))
    check("skewer: a spear of green light flies (the 3D model spear in the greens of the style, SPEAR_SIZE times its size)",
          [(model_of(e), pose(e.nbt.getCompoundOrEmpty("transformation"))[2]) for e in flying(game)], [("weapons:thing/spear_nature", (float(n["SPEAR_SIZE"]),) * 3)])
    game.tick(count=3)
    streaks = [(e, at) for e, at in effects_made(game) if model_of(e) == "weapons:vfx/thrust_nature_beam"]
    check("skewer: on every tick of its flight the spear leaves a streak of green light where it is, turned as it flies",
          (len(streaks) >= 3, {(round(at[0], 6), round(at[1], 6), e.rot) for e, at in streaks}, [round(b[1][2] - a[1][2], 6) for a, b in zip(streaks, streaks[1:])]),
          (True, {(0.5, round(64.0 + game.player.eye, 6), (0.0, 0.0))}, [PROJECTILE_STEP * PROJECTILE_STEPS] * (len(streaks) - 1)))
    check("skewer: every effect of it is in the greens of the style", {name.rsplit("_", 2)[1] for name in models(game)}, {"nature"})
    game.tick(count=8)
    check("skewer: stopped by a wall, the spear stays in it while it holds the enemy", [model_of(e) for e in things(game, "weapons.thing")], ["weapons:thing/spear_nature"])

    # --- Army of the Dead: the enemies killed within 12 blocks in the last 10 s rise as shades (30%)
    game = ultimate_game("hasta", "army_of_the_dead")
    game.mob(0, 2, health=1.0, name="victim")
    swing(game)
    check("army of the dead: an enemy killed leaves a grave", len([e for e in game.markers() if "weapons.grave" in e.tags]), 1)
    game.mob(0, 5, name="foe")
    game.cast("army_of_the_dead")
    game.tick(count=begun("hasta_army") + 1)
    check("army of the dead: it rises as a shade", (len(things(game, "weapons.shade")), [e for e in game.markers() if "weapons.grave" in e.tags]), (1, []))
    game.tick(count=80)
    claws = amounts(game, "foe")
    check("army of the dead: the shade flies to the nearest enemy and claws it for 30% each second", (len(claws) >= 2, set(claws)), (True, {b * n["SHADE_FACTOR"] // 1000}))
    game.tick(count=n["SHADE_TICKS"])
    check("army of the dead: the shades last 12 s", things(game, "weapons.shade"), [])
    game = ultimate_game("hasta", "army_of_the_dead")
    game.mob(0, 2, health=1.0, name="victim")
    swing(game)
    game.tick(count=n["GRAVE_TICKS"] + 2)
    check("army of the dead: a grave older than 10 s is gone", [e for e in game.markers() if "weapons.grave" in e.tags], [])
    game.cast("army_of_the_dead")
    game.tick(count=begun("hasta_army") + 1)
    check("army of the dead with nobody to raise: the super is given back", game.score("weapons.super"), SUPER_FULL)
    # two shades: with two enemies they take one each; with one, each has its own place around
    # it and they claw in turn
    for foes in (2, 1):
        game = ultimate_game("hasta", "army_of_the_dead")
        for _ in range(2):
            game.mob(0, 2, health=1.0, name="victim")
            swing(game)
        left = game.mob(4, 7, name="left")
        if foes == 2:
            right = game.mob(-4, 7, name="right")
        game.cast("army_of_the_dead")
        game.tick(count=begun("hasta_army") + 1)
        shades = things(game, "weapons.shade")
        check(f"army of the dead, two killed: two shades, each a 3D model ({foes} enemies)", [model_of(e) for e in shades], ["weapons:thing/shade_shadow"] * 2)
        since = game.world.tick
        game.tick(count=100)
        clawed = [(tick, name) for tick, name, _ in named(game.hits()) if tick > since]
        if foes == 2:
            check("army of the dead: two shades and two enemies: an enemy each", sorted({name for _, name in clawed}), ["left", "right"])
            check("army of the dead: each stands SHADE_RING or less from its own enemy", [min(math.dist(e.pos[::2], foe.pos[::2]) for foe in (left, right)) <= n["SHADE_RING"] + 0.01 for e in shades], [True, True])
        else:
            check("army of the dead: two shades on one enemy stand apart", math.dist(shades[0].pos[::2], shades[1].pos[::2]) > 1.0, True)
            beats = sorted({tick % n["SHADE_EVERY"] for tick, _ in clawed})
            check("army of the dead: and claw it in turn, SHADE_STAGGER ticks apart, each once a second",
                  (len(beats), (beats[-1] - beats[0]) % n["SHADE_EVERY"] in (n["SHADE_STAGGER"], n["SHADE_EVERY"] - n["SHADE_STAGGER"]), len(clawed) >= 6), (2, True, True))
            drawn = [frame for _, frame in frames_shown(game, shades[0])]
            check("army of the dead: a shade draws back (frame 2) before each claw (frame 3)", (2 in drawn and 3 in drawn, [b for a, b in zip(drawn, drawn[1:]) if a == 2][:1]), (True, [3]))

    # --- Tidal Wave: 9 blocks wide, 20 blocks ahead, 250% once, the enemies carried along
    game = ultimate_game("hasta", "tidal_wave")
    middle = game.mob(0, 5, name="middle")
    game.mob(3.5, 9, name="side"), game.mob(n["WAVE_HALF"] + 3, 6, name="outside")
    game.cast("tidal_wave")
    game.tick(count=begun("hasta_tide") + n["WAVE_TICKS"] + 2)
    check("tidal wave: 250% once to every enemy within its width", sorted((name, amount) for _, name, amount in named(game.hits())), [("middle", b * n["WAVE_FACTOR"] // 1000), ("side", b * n["WAVE_FACTOR"] // 1000)])
    check("tidal wave: the enemies it reached are carried towards its end", middle.pos[2] > 5.5 + 10, True)
    check("tidal wave: a sheet of sea in two parts, 20 blocks long, and the wave that rolls over it", (models(game).count("weapons:thing/sea_water"), "weapons:thing/wave_water" in models_seen(game)), (2, True))

    # --- Snipe: held up to 3 s, straight through walls up to 2 blocks thick, up to 600%
    b, n = PACED["telum"], numbers("telum")
    for thickness in (2, 3):
        game = ultimate_game("telum", "snipe")
        game.mob(0, 30, name="behind the wall")
        for height in (64, 65):
            for depth in range(14, 14 + thickness):
                game.world.solid.add((0, height, depth))
        game.cast("snipe")
        game.tick(count=n["LONGSHOT_LIMIT"] + 24)
        wanted = [("behind the wall", b * n["LONGSHOT_HIGH"] // 1000)] if thickness == 2 else []
        check(f"snipe: aimed to the end, 600%; a wall {thickness} blocks thick {'lets it through' if thickness == 2 else 'stops it'}", [(name, amount) for _, name, amount in named(game.hits())], wanted)
    # cast with Shift, it is aimed for as long as Shift stays held: on the tick the ultimate
    # starts the aim has lasted one tick, and it is let go on the first tick without Shift
    for more in (0, 20):
        game = ultimate_game("telum", "snipe")
        game.mob(0, 30, name="far")
        shift(game, ULTIMATE_HOLD)
        shift(game, more)
        shift(game, 30, sneaking=False)
        aimed = more + 2
        factor = aimed * (n["LONGSHOT_HIGH"] - n["LONGSHOT_LOW"]) // n["LONGSHOT_LIMIT"] + n["LONGSHOT_LOW"]
        check(f"snipe cast with Shift and Shift held {more} ticks more: let go, the arrow is worth the {aimed} ticks it was aimed ({factor / 10:g}%)",
              [(name, amount) for _, name, amount in named(game.hits())], [("far", b * factor // 1000)])
    # the arrow is too fast for the eye: on every tick it leaves a copy of itself where it is,
    # which stays LONGSHOT_WAKE ticks, so the way of the shot is a line of arrows
    game = ultimate_game("telum", "snipe")
    game.player.rot = (0.0, -20.0)
    game.cast("snipe")
    for _ in range(n["LONGSHOT_LIMIT"] + 30):
        game.tick()
        if flying(game):
            break
    arrows = flying(game)
    check("snipe: an arrow of golden light flies (the 3D model arrow, LONGSHOT_SIZE times its size)",
          [(model_of(e), pose(e.nbt.getCompoundOrEmpty("transformation"))[2]) for e in arrows], [("weapons:thing/arrow_gold", (float(n["LONGSHOT_SIZE"]),) * 3)])
    game.tick(count=5)
    copies = [(tick, e, at) for tick, what, e, at in game.world.log if what == "summon" and e not in arrows and e.type == "minecraft:item_display" and model_of(e) == "weapons:thing/arrow_gold"]
    near("snipe: on every tick of its flight the arrow leaves a copy of itself where it is: one every 4 blocks of its way",
         [math.dist(a[2], b[2]) for a, b in zip(copies, copies[1:])], [PROJECTILE_STEP * PROJECTILE_MAX_STEPS] * max(len(copies) - 1, 4), 1e-6)
    near("snipe: the copies are along the way of the shot", towards(copies[0][2], copies[-1][2]) if len(copies) > 1 else None, look_of((0.0, -20.0)), 1e-6)
    check("snipe: each copy is the arrow, as large, turned as the shot", ({e.rot for _, e, _ in copies}, {pose(e.nbt.getCompoundOrEmpty("transformation"))[2] for _, e, _ in copies}),
          ({(0.0, -20.0)}, {(float(n["LONGSHOT_SIZE"]),) * 3}))
    game.tick(count=n["LONGSHOT_WAKE"] - 2)
    check("snipe: a copy stays LONGSHOT_WAKE ticks: the first ones are gone, the last ones are still there",
          ([e.removed for tick, e, _ in copies if game.world.tick - tick >= n["LONGSHOT_WAKE"]], [e.removed for tick, e, _ in copies if game.world.tick - tick < n["LONGSHOT_WAKE"]]),
          ([True] * len([1 for tick, _, _ in copies if game.world.tick - tick >= n["LONGSHOT_WAKE"]]), [False] * len([1 for tick, _, _ in copies if game.world.tick - tick < n["LONGSHOT_WAKE"]])))
    check("snipe: some of the copies are gone, some are not", len({e.removed for _, e, _ in copies}), 2)

    # --- Stampede: 25 blocks ahead, 7 blocks wide, 300%, trampled back
    game = ultimate_game("telum", "stampede")
    trampled = [game.mob(0, 6, name="middle"), game.mob(-2.4, 10, name="left lane")]
    game.mob(6, 8, name="outside")
    game.cast("stampede")
    game.tick(count=begun("telum_stampede") + n["HERD_TICKS"] + 2)
    check("stampede: 300% once to every enemy in its way", sorted((name, amount) for _, name, amount in named(game.hits())), [("left lane", b * n["HERD_FACTOR"] // 1000), ("middle", b * n["HERD_FACTOR"] // 1000)])
    check("stampede: and they are thrown", [game.motion(e) is not None for e in trampled], [True, True])
    check("stampede: the beasts are gone", things(game, "weapons.herd"), [])

    # --- Blast Rain: a point within 30 blocks, 4 s, 20 blasts of 60% 6 blocks around it
    game = ultimate_game("telum", "blast_rain")
    game.mob(0, 12, name="target")
    game.cast("blast_rain")
    game.tick(count=begun("telum_rain") + n["RAIN_COUNT"] * n["RAIN_EVERY"] + 4)
    taken = amounts(game, "target")
    check("blast rain: 20 blasts, each a pillar of fire from the sky", models(game).count("weapons:thing/sky_beam_fire"), n["RAIN_COUNT"])
    check("blast rain: an explosive arrow is seen falling on each of them but the first ones", models(game).count("weapons:thing/arrow_bomb"), n["RAIN_COUNT"] - n["RAIN_AHEAD"])
    check("blast rain: the enemy at the point takes 60% from the ones near it", (len(taken) >= 1, set(taken)), (True, {b * n["RAIN_FACTOR"] // 1000}))

    # --- Meteor: where the player looks within 30 blocks; 1.5 s later 500% within 5, the crater burns 8 s
    b, n = PACED["focus"], numbers("focus")
    game = ultimate_game("focus", "meteor")
    game.mob(0, 12, name="target")
    game.mob(0, 12 + n["METEOR_REACH"] + 1.5, name="outside")
    game.cast("meteor")
    at = begun("focus_meteor")
    game.tick(count=at + 5)
    rocks = [e for e in game.world.entities if e.type == "minecraft:item_display" and "weapons:thing/meteor" in str(e.nbt)]
    check("meteor: a meteor (its 3D model) falls from above the point", (len(rocks), bool(rocks) and rocks[0].pos[1] > 70), (1, True))
    game.tick(count=n["METEOR_FALL"] + n["CRATER_TICKS"] + 5)
    taken = amounts(game, "target")
    check("meteor: 500% within 5 blocks, then the crater burns", (taken[:1], taken[1:]), ([b * n["METEOR_FACTOR"] // 1000], [b * n["CRATER_FACTOR"] // 1000] * (n["CRATER_TICKS"] // n["CRATER_EVERY"])))
    check("meteor: nobody farther than 5 blocks is hit by the impact", amounts(game, "outside"), [])
    # the ground: heaved twice as far as the meteor hits, flat in the middle where the crater burns
    game = ultimate_game("focus", "meteor")
    lay(game, reach=24)
    game.mob(0, 12, name="target")
    before = dict(game.world.blocks)
    game.cast("meteor")
    game.tick(count=at + n["METEOR_FALL"] + 2)
    found = {(x, z - 12) for x, _, z in raised(game)}
    wide, flat = 2 * n["METEOR_REACH"], n["CRATER_REACH"] - 1
    check("meteor: the ground is heaved 10 blocks around where it lands, twice as far as it hits: one of the heaps of that crater",
          heap_of(found, lambda heap: crater_columns(wide, flat, heap)) is not None, True)
    check("meteor: flat in the middle, where the crater burns; heaved out to its rim; no block of the world changed",
          (min(math.hypot(x, z) for x, z in found) > flat if found else None, wide - 1 <= max(math.hypot(x, z) for x, z in found) <= wide + 0.3 if found else None, game.world.blocks == before), (True, True, True))

    # --- Arcane Surge: for 8 s the spells of the player cost no mana
    game = ultimate_game("focus", "arcane_surge", nodes=["smite"])
    game.world.set_score(game.player, "weapons.id.manaRegen", -MANA_REGEN)  # the pool stands still
    full_pool = game.score("weapons.mana_max") * MANA_UNIT
    game.mob(0, 4, name="prey")
    game.cast("arcane_surge")
    game.tick(count=begun("focus_surge"))
    game.world.set_score(game.player, "weapons.mana", full_pool)
    game.cast("smite", wait=True)
    game.tick(count=3)
    check("arcane surge: while it lasts a spell costs no mana", game.score("weapons.mana"), full_pool)
    game.tick(count=n["SURGE_TICKS"])
    game.cast("smite", wait=True)
    game.tick(count=3)
    check("arcane surge: for 8 s: after it a spell pays its mana again",
          full_pool - game.score("weapons.mana"), ability_mana("focus", "smite", node_cost("focus", "Smite")) * MANA_UNIT)

    # --- Divine Hymn: held up to 6 s; each second 6% healed to the player and the allies within 10, 80% to the enemies
    game = ultimate_game("focus", "divine_hymn")
    friend = game.ally(0, 3, max_hp=1000, hp=500)
    game.mob(0, 5, name="enemy"), game.mob(0, n["HYMN_REACH"] + 2, name="far")
    game.cast("divine_hymn")
    game.tick(count=n["HYMN_LIMIT"] + 10)
    verses = len([t for t in range(1, n["HYMN_LIMIT"]) if t % n["HYMN_EVERY"] == 1])
    check("divine hymn: a verse each second, 80% to the enemies within 10 blocks", [(name, amount) for _, name, amount in named(game.hits())], [("enemy", b * n["HYMN_FACTOR"] // 1000)] * verses)
    check("divine hymn: and 6% of the max health to the allies within 10 blocks", game.score("weapons.hp", friend), 500 + verses * 1000 * n["HYMN_HEAL"] // 100)
    game = ultimate_game("focus", "divine_hymn")
    game.mob(0, 5, name="enemy")
    shift(game, ULTIMATE_HOLD)
    shift(game, 2 * n["HYMN_EVERY"])
    shift(game, 3 * n["HYMN_EVERY"], sneaking=False)
    sung = len([t for t in range(1, 2 * n["HYMN_EVERY"] + 2) if t % n["HYMN_EVERY"] == 1])
    check("divine hymn cast with Shift: it is sung while Shift stays held, and ends when it is let go", ([(name, amount) for _, name, amount in named(game.hits())], game.score("weapons.channel")),
          ([("enemy", b * n["HYMN_FACTOR"] // 1000)] * sung, 0))


# =============================================================== Acies
def acies():
    b, n = PACED["acies"], numbers("acies")

    # --- Puncture: 180% damage, always a critical hit
    game = play("acies", "puncture")
    game.mob(0, 2, name="front"), game.mob(1.5, 2, name="side")
    game.cast("puncture")
    at = 1 + EVENTS["acies_puncture"][0]
    game.tick(count=at)
    check("puncture: 180%, a critical hit, on the enemy in front only", named(game.hits()), [(at, "front", b * 1800 // 1000 * CRIT // 1000)])
    check("puncture: effects are shown with the hit", shown(game, at) >= 2, True)
    game.tick(count=40)
    check("puncture: no effect is left behind", effects(game), [])
    game = play("acies", "puncture")
    game.cast("puncture")
    game.tick(count=12)
    game.mob(0, 2, name="front")
    game.tick(hold=True)
    game.tick(count=10)
    check("puncture that hit nobody: the next stab is not a critical hit", named(game.hits()), [(13 + EVENTS["acies_stab"][0], "front", PLAIN["acies"])])

    # --- Whirling Blades: dash 6 blocks through the enemies, each one takes 120%
    game = play("acies", "whirling_blades")
    for name, right, ahead in (("near", 0, 1.5), ("mid", 0, 4), ("beside", 1.5, 3), ("far", 0, 6.5), ("away", 4.5, 3), ("behind", 0, -4)):
        game.mob(right, ahead, name=name)
    game.cast("whirling_blades")
    game.tick()
    check("whirling blades: the dash: the lift on its first tick, its push asked for the next", launch_state(game), (LIFT_PUSH, impulse_number("dash_6@0")))
    move_to(game, 0, 1)
    game.tick()
    check("whirling blades: the push of the dash (looking level)", launch_state(game), (impulse_number("dash_6@0"), 0))
    for step in range(2, 7):  # the dash: a block a tick
        move_to(game, 0, step)
        game.tick()
    check("whirling blades: the push is asked for once", launch_state(game), (0, 0))
    game.tick(count=20)
    hits = named(game.hits())
    check("whirling blades: every enemy the dash passes takes 120%, once", sorted((name, amount) for _, name, amount in hits),
          sorted((name, b * 1200 // 1000) for name in ("near", "mid", "beside", "far")))
    check("whirling blades: in the order the dash reaches them", [name for _, name, _ in hits][0], "near")
    move_to(game, 0, 0)
    game.cast("whirling_blades")
    game.tick(count=3)
    check("whirling blades: the next dash cuts the same enemy again", [name for _, name, _ in named(game.hits())].count("near"), 2)

    # --- Eviscerate: 150% damage, up to 450% on an enemy close to death
    for label, health, factor in (("at full health: 150%", 1000000.0, 1500), ("with a quarter of its health: 375%", 250000.0, 3750), ("with a thousandth of its health: 449.7%", 1000.0, 4497)):
        game = play("acies", "eviscerate")
        game.mob(0, 2, name="front").health = health
        game.cast("eviscerate")
        at = 1 + EVENTS["acies_eviscerate"][0]
        game.tick(count=at)
        check(f"eviscerate, enemy {label}", named(game.hits()), [(at, "front", b * factor // 1000)])

    # --- Blade Flurry: stabs faster and faster; let go, every stab lands again at once, at
    # half damage. It goes on by itself; its key pressed again lets it go
    stab_at, factor = EVENTS["acies_flurry"][0], n["FLURRY_FACTOR"]
    for held in (20, 34):
        game = play("acies", "blade_flurry")
        game.mob(0, 2, name="front")
        game.cast("blade_flurry")
        game.tick(count=held)
        released = let_go(game, "blade_flurry")
        game.tick(count=24)
        starts, tick, wait = [], 1, 0
        while tick < released:  # the rule: the wait between two stabs shrinks by a tick each stab
            starts.append(tick)
            tick += max(n["FLURRY_GAP"] - (len(starts) - 1), n["FLURRY_MIN"])
        wanted = sorted([*[(tick + stab_at, "front", b * factor // 1000) for tick in starts], (released, "front", b * (factor // 2) * len(starts) // 1000)])
        check(f"blade flurry, its key pressed again after {held} ticks: {len(starts)} stabs faster and faster, then all of them again at half damage", sorted(named(game.hits())), wanted)
        gaps = [later - earlier for earlier, later in zip(starts, starts[1:])]
        check(f"blade flurry let go after {held} ticks: the stabs do get faster", gaps == sorted(gaps, reverse=True) and gaps[0] > gaps[-1], True)
        check("blade flurry: no attack of the weapon starts while it goes on", [move for _, move in game.moves() if not move.startswith("acies_flurry")], [])
    game = play("acies", "blade_flurry")
    game.mob(0, 2, name="front")
    game.cast("blade_flurry")
    game.tick(count=n["FLURRY_LIMIT"] + 30)
    ended = [tick for tick, _, amount in named(game.hits()) if amount > b * factor // 1000]
    check("blade flurry left alone: it goes on by itself and ends at its limit", ended[:1], [n["FLURRY_LIMIT"]])
    # a key held down (Q, F) repeats: an event every tick after a wait. The ability goes on
    # while they come, and is let go CHANNEL_RELEASE ticks after the last
    game = play("acies", "blade_flurry")
    game.mob(0, 2, name="front")
    game.cast("blade_flurry")
    game.tick(count=10)
    for _ in range(15):
        game.cast("blade_flurry")
        game.tick()
    going = game.score("weapons.channel")
    game.tick(count=20)
    ended = [tick for tick, _, amount in named(game.hits()) if amount > b * factor // 1000]
    check("blade flurry, its key held down: it goes on while the key repeats, and is let go when it stops", (going >= 1, ended), (True, [24 + CHANNEL_RELEASE]))
    game = play("acies", "blade_flurry")
    game.mob(0, 2, name="front")
    game.cast("blade_flurry")
    game.tick(count=CHANNEL_DEBOUNCE - 1)
    game.cast("blade_flurry")
    game.tick(count=20)
    check("blade flurry: a second press right after the first (a double click) does not let it go", game.score("weapons.channel") >= 1, True)

    # --- Riposte: for 1.5 s you parry the next hit from the front and answer with a critical
    # hit for 250% damage
    game = play("acies", "riposte")
    front, back = game.mob(0, 2, name="front"), game.mob(0, -2, name="back")
    game.cast("riposte")
    game.tick(count=5)
    lost = game.hurt(back)
    check("riposte: a hit from behind is not parried", (lost > 0, named(game.hits())), (True, []))
    lost = game.hurt(front)
    check("riposte: a hit from the front does nothing, the attacker takes 250% as a critical hit", (lost, [(name, amount) for _, name, amount in named(game.hits())]),
          (0, [("front", b * 2500 // 1000 * CRIT // 1000)]))
    lost = game.hurt(front)
    check("riposte: only the next hit", (lost > 0, len(game.hits())), (True, 1))
    game = play("acies", "riposte")
    front = game.mob(0, 2, name="front")
    game.cast("riposte")
    game.tick(count=29)  # cast on tick 0: the hits of the ticks 0 to 29 are within 1.5 s
    check("riposte: still up on the last tick of its 1.5 s", game.hurt(front), 0)
    game = play("acies", "riposte")
    front = game.mob(0, 2, name="front")
    game.cast("riposte")
    game.tick(count=30)
    check("riposte: over after 1.5 s", (game.hurt(front) > 0, game.hits()), (True, []))
    game.tick(count=10)
    check("riposte: the blade is lowered and no effect is left", (game.score("weapons.move"), effects(game)), (0, []))
    game = play("acies", "riposte")
    archer = game.mob(0, n["RIPOSTE_REACH"] + 2, name="archer")
    game.cast("riposte")
    game.tick(count=3)
    check("riposte: an attacker out of reach is parried but not hit back", (game.hurt(archer), game.hits()), (0, []))

    # --- Fan of Knives: 5 knives in a fan, each deals 80% to the first enemy it meets
    game = play("acies", "fan_of_knives")
    angle = n["FAN_ANGLE"]
    for knife in range(-2, 3):
        game.mob(6 * math.sin(math.radians(knife * angle)), 6 * math.cos(math.radians(knife * angle)), name=f"knife {knife}")
        game.mob(9 * math.sin(math.radians(knife * angle)), 9 * math.cos(math.radians(knife * angle)), name=f"behind {knife}")
    game.cast("fan_of_knives")
    thrown = 1 + EVENTS["acies_fan"][0]
    game.tick(count=thrown)
    knives = [e for e in game.world.entities if "weapons.projectile" in e.tags]
    check("fan of knives: 5 knives leave together", (len(knives), all(e.type == "minecraft:item_display" for e in knives)), (5, True))
    near("fan of knives: spread in a fan", sorted(e.rot[0] for e in knives), [knife * angle for knife in range(-2, 3)], 0.01)
    game.tick(count=30)
    check("fan of knives: each deals 80% to the first enemy it meets", sorted((name, amount) for _, name, amount in named(game.hits())),
          sorted((f"knife {knife}", b * 800 // 1000) for knife in range(-2, 3)))
    check("fan of knives: nothing is left flying", [e for e in game.world.entities if "weapons.projectile" in e.tags], [])

    # --- Shadowstep: appear behind an enemy within 10 blocks; your next stab deals 150%
    game = play("acies", "shadowstep")
    game.mob(0, 8, name="far")
    game.cast("shadowstep")
    game.tick()
    near("shadowstep: behind the enemy looked at, turned to it", (*game.player.pos, abs(game.player.rot[0])), (0.5, 64.0, 10.0, 180.0))
    check("shadowstep: nothing of the aim is left", (game.markers(), things(game, "weapons.aim")), ([], []))
    game.tick(hold=True, count=1)
    game.tick(count=8)
    game.tick(hold=True, count=1)
    game.tick(count=8)
    check("shadowstep: the next stab deals 150%, the one after is plain", [amount for _, _, amount in named(game.hits())], [PLAIN["acies"] * 1500 // 1000, PLAIN["acies"]])
    game = play("acies", "shadowstep")
    game.mob(0, 12, name="too far")
    game.cast("shadowstep")
    game.tick(hold=True, count=1)
    check("shadowstep with no enemy within 10 blocks: the player stays", game.player.pos, (0.5, 64.0, 0.5))
    game = play("acies", "shadowstep")
    game.mob(0, 8, name="far")
    game.cast("shadowstep")
    game.tick()
    move_to(game, 0, 0, yaw=0)
    game.tick(hold=True, count=1)  # a stab at nobody
    game.tick(count=8)
    move_to(game, 0, 6, yaw=0)
    game.tick(hold=True, count=1)
    game.tick(count=8)
    check("shadowstep: a stab that hits nobody does not use it up", [amount for _, _, amount in named(game.hits())], [PLAIN["acies"] * 1500 // 1000])

    # the way of the step: a body two blocks tall must be able to go in a straight line from
    # the player to the spot behind the enemy (weapons:move/way); refused, the mana is back
    def across(game, z, height=0, block=None):
        """A line of blocks across the way at z: solid ones `height` high, or one of `block`."""
        for way_x in range(-2, 3):
            for way_y in range(64, 64 + height):
                game.world.solid.add((way_x, way_y, z))
            if block:
                game.world.blocks[(way_x, 64, z)] = block

    game = play("acies", "shadowstep")
    game.mob(0, 6, name="prey")
    across(game, 3, height=2)
    game.cast("shadowstep")
    game.tick()
    check("shadowstep: a wall two blocks high hides the enemy: no step, the mana is back",
          (game.player.pos, game.score("weapons.mana") - game.score("weapons.mana_max") * 1000), ((0.5, 64.0, 0.5), 0))
    for barrier in ("minecraft:oak_fence", "minecraft:cobblestone_wall"):
        game = play("acies", "shadowstep")
        game.mob(0, 6, name="prey")
        across(game, 3, block=barrier)
        game.cast("shadowstep")
        game.tick()
        check(f"shadowstep: {barrier.split(':')[1].replace('_', ' ')} between (the eyes see the enemy): no step, the mana is back",
              (game.player.pos, game.score("weapons.mana") - game.score("weapons.mana_max") * 1000), ((0.5, 64.0, 0.5), 0))
    game = play("acies", "shadowstep")
    game.mob(0, 6, name="prey")  # the spot 1.5 past it is inside the wall, the ground past that free
    across(game, 8, height=2)
    game.cast("shadowstep")
    game.tick()
    check("shadowstep: a wall right behind the enemy: no step, the mana is back",
          (game.player.pos, game.score("weapons.mana") - game.score("weapons.mana_max") * 1000), ((0.5, 64.0, 0.5), 0))
    game = play("acies", "shadowstep")
    game.mob(0, 6, name="prey")
    across(game, 3, height=1)  # a rise of one block, open above: the way climbs it
    game.cast("shadowstep")
    game.tick()
    near("shadowstep: a rise of one block on the way is climbed; the step still lands at the enemy's level",
         (*game.player.pos, abs(game.player.rot[0])), (0.5, 64.0, 8.0, 180.0))
    game = play("acies", "shadowstep")
    game.mob(0, 6, name="prey")
    for gap_x in range(-2, 3):
        for gap_z in (3, 4):
            game.world.blocks[(gap_x, 63, gap_z)] = "minecraft:air"  # a gap in the floor
    game.cast("shadowstep")
    game.tick()
    near("shadowstep: a gap on the way is crossed in the air", (*game.player.pos, abs(game.player.rot[0])), (0.5, 64.0, 8.0, 180.0))
    # an enemy two blocks lower, down a slope of steps: the step lands on its ground
    game = play("acies", "shadowstep")
    prey = game.mob(0, 6, name="prey")
    prey.pos = (0.5, 62.0, 6.5)
    for slope_x in range(-2, 3):
        for slope_z in range(3, 10):
            game.world.blocks[(slope_x, 63, slope_z)] = "minecraft:air"  # one step down at z 3
            if slope_z >= 4:
                game.world.blocks[(slope_x, 62, slope_z)] = "minecraft:air"  # and one more at z 4
    game.player.rot = (0.0, 18.0)  # looking down at the enemy
    game.cast("shadowstep")
    game.tick()
    near("shadowstep: an enemy two blocks lower down a slope of steps: the step lands on its ground",
         (*game.player.pos, abs(game.player.rot[0])), (0.5, 62.0, 8.0, 180.0))
    # an enemy on a ledge three blocks up with a sheer face: a body cannot go there
    game = play("acies", "shadowstep")
    prey = game.mob(0, 6, name="prey")
    prey.pos = (0.5, 67.0, 6.5)
    for ledge_x in range(-2, 3):
        for ledge_z in range(5, 10):
            for ledge_y in (64, 65, 66):
                game.world.solid.add((ledge_x, ledge_y, ledge_z))
    game.player.rot = (0.0, -28.0)  # looking up at the enemy
    game.cast("shadowstep")
    game.tick()
    check("shadowstep: an enemy on a ledge three blocks up with a sheer face: no step, the mana is back",
          (game.player.pos, game.score("weapons.mana") - game.score("weapons.mana_max") * 1000), ((0.5, 64.0, 0.5), 0))
    # a diagonal wall of full blocks, three high, corner to corner, crossed square-on: the
    # body's width at the head (ROOM of weapons:move/way) closes the corner gaps for every
    # placement of the crossing line: a sweep over one period of the wall never teleports
    slipped = []
    for sweep in range(29):
        along = 0.05 * sweep * math.sqrt(0.5)
        game = play("acies", "shadowstep")
        for cell in range(-6, 13):
            for wall_y in (64, 65, 66):
                game.world.solid.add((cell, wall_y, cell))
        game.player.pos = (4.5 + along, 64.0, 0.5 + along)
        game.player.rot = (45.0, 0.0)
        prey = game.mob(0, 0, name="prey")
        prey.pos = (-0.5 + along, 64.0, 5.5 + along)
        start = game.player.pos
        game.cast("shadowstep")
        game.tick()
        if game.player.pos != start:
            slipped.append(round(0.05 * sweep, 2))
    check("shadowstep: a diagonal wall of full blocks is never crossed, wherever the line meets it", slipped, [])
    # a doorway one block wide in a wall two high: the way passes through its middle
    game = play("acies", "shadowstep")
    for jamb_x in range(-4, 5):
        if jamb_x:
            for jamb_y in (64, 65):
                game.world.solid.add((jamb_x, jamb_y, 3))
    game.mob(0, 6, name="prey")
    game.cast("shadowstep")
    game.tick()
    near("shadowstep: a doorway one block wide, crossed straight through its middle",
         (*game.player.pos, abs(game.player.rot[0])), (0.5, 64.0, 8.0, 180.0))
    game = play("acies", "shadowstep")
    for jamb_x in range(-4, 5):
        if jamb_x:
            for jamb_y in (64, 65):
                game.world.solid.add((jamb_x, jamb_y, 3))
    slant = math.tan(math.radians(15.0))
    game.player.pos = (0.5 + 3 * slant, 64.0, 0.5)
    game.player.rot = (15.0, 0.0)
    prey = game.mob(0, 0, name="prey")
    prey.pos = (0.5 - 3 * slant, 64.0, 6.5)
    reach_in = 1.5 / math.hypot(6 * slant, 6.0)
    behind_at = (prey.pos[0] - 6 * slant * reach_in, 64.0, prey.pos[2] + 6.0 * reach_in)
    game.cast("shadowstep")
    game.tick()
    near("shadowstep: the doorway crossed at 15 degrees through its middle", game.player.pos, behind_at)
    # a corridor one block wide, the player and the enemy in it
    game = play("acies", "shadowstep")
    for side_x in (-1, 1):
        for side_z in range(-1, 10):
            for side_y in (64, 65):
                game.world.solid.add((side_x, side_y, side_z))
    game.mob(0, 5, name="prey")
    game.cast("shadowstep")
    game.tick()
    near("shadowstep: a corridor one block wide is walked to behind the enemy",
         (*game.player.pos, abs(game.player.rot[0])), (0.5, 64.0, 7.0, 180.0))

    # --- Shadow Double: a double for 6 s; it fights on its own, copies your stabs at 40%
    # and draws the enemies
    game = play("acies", "shadow_double")
    game.mob(0, 2, name="by the double"), game.mob(0, 22, name="by the player"), game.mob(0, 2 + n["DOUBLE_LURE"] + 2, name="far")
    game.cast("shadow_double")
    left = 1 + EVENTS["acies_double"][0]
    game.tick(count=left)
    doubles = things(game, "weapons.double")
    check("shadow double: an image of the player where they stand", [(e.type, e.pos) for e in doubles], [("minecraft:mannequin", (0.5, 64.0, 0.5))])
    check("shadow double: with the skin of the player", str(doubles[0].nbt.getCompoundOrEmpty("profile")), f"{{id:[I;{game.player.number},0,0,0]}}")
    game.tick(count=12)
    check("shadow double: the enemies around turn on it, once each", [(name, by) for _, name, by in taunts(game)], [("by the double", "mannequin")])
    move_to(game, 0, 20)
    game.tick(hold=True, count=1)
    game.tick(count=8)
    stab = [amount for _, name, amount in named(game.hits()) if name == "by the player"]
    check("shadow double: the stab of the player lands plain", stab, [PLAIN["acies"]])
    # the double stabs the enemy in its reach by itself at the rhythm of the main attack
    # (from its first tick, a stab restarts the wait), and the player's stab is copied on top
    interval = cooldown_ticks()[game.score("weapons.speed_tier")]
    copy_tick = left + 13 + EVENTS["acies_stab"][0]
    expected, wait = [], 0
    for own_tick in range(left + 1, left + 22):
        wait = max(wait - 1, 0)
        if wait == 0:
            expected.append(own_tick)
            wait = interval
        if own_tick == copy_tick:
            expected.append(own_tick)
            wait = interval
    check("shadow double: it stabs the enemy next to it by itself at the attack rhythm, and copies the player's stab, each at 40%",
          [(tick, amount) for tick, name, amount in named(game.hits()) if name == "by the double"],
          [(own_tick, PLAIN["acies"] * 400 // 1000) for own_tick in expected])
    game.tick(count=120)
    check("shadow double: gone after 6 s", (things(game, "weapons.double"), game.score("weapons.a.double")), ([], 0))
    removed = [tick for tick, what, entity, _ in game.world.log if what == "kill" and entity.type == "minecraft:mannequin"]
    check("shadow double: it stood for 6 s", removed, [left + 120])
    game = play("acies", "shadow_double")
    game.cast("shadow_double")
    game.tick(count=10)
    game.cast("shadow_double")
    game.tick(count=10)
    check("shadow double: one at a time", len(things(game, "weapons.double")), 1)
    game = play("acies", "shadow_double")
    game.cast("shadow_double")
    game.tick(count=10)
    game.player.items.pop("hotbar.0")
    game.check()
    game.tick()
    check("shadow double: it goes when the weapon is put away", things(game, "weapons.double"), [])

    # --- Umbral Blades: for 6 s, enemies within 2 blocks take 30% twice a second
    game = play("acies", "umbral_blades")
    game.mob(0, 1.5, name="close"), game.mob(0, 2.5, name="out of reach")
    game.cast("umbral_blades")
    raised = 1 + EVENTS["acies_umbral"][0]
    game.tick(count=raised + 125)
    check("umbral blades: 30% twice a second for 6 s to the enemies within 2 blocks", named(game.hits()), [(raised + 1 + 10 * cut, "close", b * 300 // 1000) for cut in range(12)])
    check("umbral blades: the blades are gone afterwards", effects(game), [])
    game = play("acies", "umbral_blades")
    game.cast("umbral_blades")
    game.tick(count=raised + 5)
    check("umbral blades: the blades circle the player", len([e for e in effects(game) if "weapons.umbral" in e.tags]), 1)
    move_to(game, 3, 3)
    game.tick()
    blades = [e for e in effects(game) if "weapons.umbral" in e.tags][0]
    near("umbral blades: and follow them (the display is at the player's feet, its picture 0.9 above)", (*blades.pos, float(blades.nbt.getCompoundOrEmpty("transformation").getListOrEmpty("translation").getFloatOr(1, 0.0))), (*game.player.pos, 0.9))


# =============================================================== Gladius
def gladius():
    b, n = PACED["gladius"], numbers("gladius")

    # --- Mortal Strike: 220% damage to every enemy in your sweep
    for nodes, wanted in (([], [0, 30]), (["wide_arc"], [0, 30, 65])):
        game = play("gladius", "mortal_strike", nodes)
        for angle in (0, 30, 65, 120):
            polar(game, angle, 2.5)
        game.cast("mortal_strike")
        at = 1 + EVENTS["gladius_mortal"][0]
        game.tick(count=at)
        check(f"mortal strike{' with wide arc' if nodes else ''}: 220% to every enemy in the sweep", sorted(named(game.hits())), sorted((at, f"{angle}deg", b * 2200 // 1000) for angle in wanted))
    game.tick(count=30)
    check("mortal strike: no effect is left behind", effects(game), [])

    # --- Sweeping Edge: 150% damage to every enemy within 4 blocks, pushing them back
    game = play("gladius", "sweeping_edge")
    close = [game.mob(0, 3, name="ahead"), game.mob(0, -3.5, name="behind"), game.mob(3, 0, name="right")]
    game.mob(0, 4.6, name="too far")
    game.cast("sweeping_edge")
    at = 1 + EVENTS["gladius_edge"][0]
    game.tick(count=at)
    check("sweeping edge: 150% to every enemy within 4 blocks", sorted(named(game.hits())), sorted((at, e.name, b * 1500 // 1000) for e in close))
    pushed = [Game.motion(e) for e in close]
    check("sweeping edge: each is pushed away from the player", [m is not None and (sign(m[0]), sign(m[2])) for m in pushed], [(0, 1), (0, -1), (-1, 0)])

    # --- Sunder: 200% damage, and for 6 s the enemy takes 25% more damage
    game = play("gladius", "sunder")
    front = game.mob(0, 2, name="front")
    game.mob(1.5, 2, name="side")
    game.cast("sunder")
    at = 1 + EVENTS["gladius_sunder"][0]
    game.tick(count=at)
    check("sunder: 200% to the enemy in front", named(game.hits()), [(at, "front", b * 2000 // 1000)])
    check("sunder: an icon over it", icons(game, front), ["sunder"])
    game.tick(count=60)
    swing(game)
    plain = PLAIN["gladius"]
    check("sunder: within 6 s it takes 25% more, the enemy beside it does not", (amounts(game, "front")[-1], amounts(game, "side")[-1]), (plain * 1250 // 1000, plain))
    game.tick(count=60)
    swing(game)
    check("sunder: after 6 s it takes the plain hit again, and the icon is gone", (amounts(game, "front")[-1], icons(game, front)), (plain, []))

    # --- Judgment: a hammer up to 15 blocks, 150%; judged for 8 s: your hits heal 3% of their damage
    game = play("gladius", "judgment")
    judged = game.mob(0, 10, name="judged")
    game.cast("judgment")
    thrown = 1 + EVENTS["gladius_judgment"][0]
    at = lands(thrown, 10, n["JUDGMENT_SPEED"])
    health = game.score("weapons.hp")
    game.tick(count=at)
    check("judgment: the hammer deals 150% to the enemy it reaches", named(game.hits()), [(at, "judged", b * 1500 // 1000)])
    check("judgment: the enemy is judged, the hammer itself heals nothing", (icons(game, judged), game.score("weapons.hp")), (["judged"], health))
    move_to(game, 0, 8)
    swing(game)
    check("judgment: a hit on the judged enemy heals 3% of its damage", game.score("weapons.hp") - health, PLAIN["gladius"] * 30 // 1000)
    game.tick(count=160)
    health = game.score("weapons.hp")
    swing(game)
    check("judgment: no more after 8 s", (game.score("weapons.hp"), icons(game, judged)), (health, []))
    check("judgment: no hammer is left flying", [e for e in game.world.entities if "weapons.projectile" in e.tags], [])
    game = play("gladius", "judgment")
    game.mob(0, 17, name="too far")
    game.cast("judgment")
    game.tick(count=40)
    check("judgment: the hammer flies 15 blocks, no further", (game.hits(), [e for e in game.world.entities if "weapons.projectile" in e.tags]), ([], []))

    # --- Consecration: the ground 4 blocks around for 8 s: enemies take 40% each second, you take 15% less on it
    game = play("gladius", "consecration")
    game.mob(0, 3, name="on it"), game.mob(0, 5, name="off it")
    game.cast("consecration")
    blessed = 1 + EVENTS["gladius_consecrate"][0]
    game.tick(count=blessed + 170)
    check("consecration: 40% each second for 8 s to the enemies within 4 blocks", named(game.hits()), [(blessed + 20 * second, "on it", b * 400 // 1000) for second in range(1, 9)])
    check("consecration: nothing is left after it", (things(game, "weapons.thing"), effects(game)), ([], []))
    game = play("gladius", "consecration")
    attacker = game.mob(0, 2)
    game.cast("consecration")
    game.tick(count=blessed + 3)
    check("consecration: on it the player takes 15% less damage", game.hurt(attacker), 85)
    move_to(game, 0, 6)
    game.tick(count=3)
    check("consecration: off it the whole hit", game.hurt(attacker), 100)

    # --- Divine Storm: 200% within 5 blocks, allies in it are healed for 10% of their max health
    game = play("gladius", "divine_storm")
    game.mob(0, 4, name="in"), game.mob(3, -3, name="behind"), game.mob(0, 6, name="out")
    friend, far = game.ally(2, 2, max_hp=1000, hp=500), game.ally(0, 8, max_hp=1000, hp=500)
    health = game.score("weapons.max_hp") // 2
    game.world.set_score(game.player, "weapons.hp", health)
    game.cast("divine_storm")
    at = 1 + EVENTS["gladius_storm"][0]
    game.tick(count=at)
    check("divine storm: 200% to every enemy within 5 blocks", sorted(named(game.hits())), sorted((at, name, b * 2000 // 1000) for name in ("in", "behind")))
    check("divine storm: an ally in it heals 10% of their max health, one further away nothing", (game.score("weapons.hp", friend), game.score("weapons.hp", far)), (600, 500))
    check(f"divine storm: the caster is {'' if SELF_IS_ALLY else 'not '}an ally of themselves (SELF_IS_ALLY)", game.score("weapons.hp") - health,
          game.score("weapons.max_hp") // 10 if SELF_IS_ALLY else 0)

    # --- Wind Slash: a blade of wind flies 12 blocks: 130% to every enemy it passes through
    game = play("gladius", "wind_slash")
    for distance in (3, 6, 10):
        game.mob(0, distance, name=f"at {distance}")
    game.mob(0, 14.5, name="too far")
    game.cast("wind_slash")
    cut = 1 + EVENTS["gladius_wind"][0]
    game.tick(count=cut + 15)
    check("wind slash: 130% to every enemy on 12 blocks, each once", sorted(named(game.hits())), sorted((lands(cut, distance, reach=1.5), f"at {distance}", b * 1300 // 1000) for distance in (3, 6, 10)))
    check("wind slash: nothing is left flying", [e for e in game.world.entities if "weapons.projectile" in e.tags], [])

    # --- Dash Strike: dash 7 blocks and sweep at the end for 160%; within 3 s you can dash once more
    game = play("gladius", "dash_strike")
    game.mob(0, 9, name="at the end")
    game.cast("dash_strike")
    game.tick()
    check("dash strike: the dash: the lift on its first tick, its push asked for the next", launch_state(game), (LIFT_PUSH, impulse_number("dash_7@0")))
    move_to(game, 0, 7)
    at = 1 + EVENTS["gladius_dash"][1]
    game.tick(count=at - 1)
    check("dash strike: a sweep at the end for 160%", named(game.hits()), [(at, "at the end", b * 1600 // 1000)])
    check("dash strike: for 3 s a sign at the feet: once more", (len(things(game, "weapons.redash")), game.score("weapons.a.redash") > 0), (1, True))
    game.tick(count=10)
    game.cast("dash_strike")
    game.tick()
    check("dash strike: the second dash, and the sign is gone", (launch_state(game), len(things(game, "weapons.redash")), game.score("weapons.a.redash")), ((LIFT_PUSH, impulse_number("dash_7@0")), 0, 0))
    game = play("gladius", "dash_strike")
    game.cast("dash_strike")
    game.tick(count=2 + n["REDASH_TICKS"])
    check("dash strike: after 3 s the sign is gone by itself", (len(things(game, "weapons.redash")), game.score("weapons.a.redash")), (0, 0))

    # --- Rising Cut: 170%, the enemies in the sweep are thrown into the air; hits on enemies in the air are critical hits
    game = play("gladius", "rising_cut")
    front = game.mob(0, 2, name="front")
    game.cast("rising_cut")
    at = 1 + EVENTS["gladius_rising"][0]
    game.tick(count=at)
    check("rising cut: 170% to the enemy in the sweep", named(game.hits()), [(at, "front", b * 1700 // 1000)])
    near("rising cut: it is thrown up", Game.motion(front), (0.0, n["RISING_LIFT"], 0.0))
    front.on_ground = False
    swing(game)
    check("rising cut: a hit on it in the air is a critical hit", amounts(game, "front")[-1], PLAIN["gladius"] * CRIT // 1000)
    front.on_ground = True
    game.tick(count=3)
    swing(game)
    check("rising cut: back on the ground, a plain hit", amounts(game, "front")[-1], PLAIN["gladius"])


# =============================================================== Gravis
def gravis():
    b, n = PACED["gravis"], numbers("gravis")

    # --- Leap Slam: leap up to 8 blocks and slam where you land: 150% within 3 blocks
    game = play("gravis", "leap_slam")
    game.mob(0, -1.5, name="where it started"), game.mob(0, 9, name="where it lands"), game.mob(2, 9.5, name="beside"), game.mob(0, 12, name="too far")
    game.cast("leap_slam")
    game.tick(hold=True)
    check("leap slam: nothing looked at within 8 blocks: the leap of 8, its push on the next tick", launch_state(game), (LIFT_PUSH, impulse_number("leap_8@0")))
    game.player.on_ground = False
    for step in range(1, 9):  # in the air, a block a tick, the attack button held all the while
        move_to(game, 0, step)
        game.tick(hold=True)
    check("leap slam: nothing happens in the air, and no attack starts", (game.hits(), [move for _, move in game.moves()]), ([], ["gravis_leap"]))
    game.player.on_ground = True
    game.tick()
    check("leap slam: on the landing, 150% within 3 blocks", sorted(named(game.hits())), sorted((10, name, b * 1500 // 1000) for name in ("where it lands", "beside")))
    game = play("gravis", "leap_slam")
    game.cast("leap_slam")
    game.player.on_ground = False
    game.tick(count=n["LEAP_LIMIT"] + 5)
    check("leap slam: a leap that never lands ends by itself", [move for _, move in game.moves()], ["gravis_leap", "gravis_slam"])
    game = play("gravis", "leap_slam")
    game.mob(0, 5, name="looked at")
    game.cast("leap_slam")
    game.tick()
    check("leap slam: up to 8 blocks: an enemy looked at 5 blocks away, the leap of 5", launch_state(game), (LIFT_PUSH, impulse_number("leap_5@0")))
    game = play("gravis", "leap_slam")
    game.player.rot = (0.0, 45.0)  # at the ground, 1.6 blocks ahead
    game.cast("leap_slam")
    game.tick()
    check("leap slam: looking at the ground in front, the shortest leap, aimed for that pitch", launch_state(game), (LIFT_PUSH, impulse_number("leap_2@45")))

    # --- Bloodthirst: 200%, heals 15% of the damage dealt, 30% below half health
    for label, share, heal in (("above half health: 15%", 60, 150), ("below half health: 30%", 40, 300)):
        game = play("gravis", "bloodthirst")
        game.mob(0, 2, name="front")
        health = game.score("weapons.max_hp") * share // 100
        game.world.set_score(game.player, "weapons.hp", health)
        game.cast("bloodthirst")
        at = 1 + EVENTS["gravis_thirst"][0]
        game.tick(count=at)
        check(f"bloodthirst {label} of the 200% dealt", (named(game.hits()), game.score("weapons.hp") - health), ([(at, "front", b * 2000 // 1000)], b * 2000 // 1000 * heal // 1000))
    game = play("gravis", "bloodthirst")
    health = game.score("weapons.hp")
    game.cast("bloodthirst")
    game.tick(count=at)
    check("bloodthirst that hits nobody heals nothing", game.score("weapons.hp"), health)

    # --- Intimidating Cry: enemies within 8 blocks are thrown back, your next 2 swings deal double damage
    game = play("gravis", "intimidating_cry")
    front, behind = game.mob(0, 2.5, name="front"), game.mob(0, -5, name="behind")
    far = game.mob(0, 9, name="far")
    game.cast("intimidating_cry")
    game.tick(count=1 + EVENTS["gravis_cry"][0])
    thrown = [Game.motion(e) for e in (front, behind)]
    check("intimidating cry: the enemies within 8 blocks are thrown back, unhurt", ([m is not None and (sign(m[0]), sign(m[1]), sign(m[2])) for m in thrown], Game.motion(far), game.hits()),
          ([(0, 1, 1), (0, 1, -1)], None, []))
    check("intimidating cry: a sign at the feet while swings are doubled", len(things(game, "weapons.cry")), 1)
    for _ in range(3):
        swing(game)
    check("intimidating cry: the next 2 swings deal double damage, the third does not", (amounts(game, "front"), len(things(game, "weapons.cry"))), ([2 * PLAIN["gravis"], 2 * PLAIN["gravis"], PLAIN["gravis"]], 0))

    # --- Bull Rush: charge 8 blocks: enemies in the way take 130% and are carried along to the end
    game = play("gravis", "bull_rush")
    first, second = game.mob(0, 3, name="first"), game.mob(0, 6, name="second")
    game.mob(3, 4, name="aside")
    game.cast("bull_rush")
    game.tick()
    check("bull rush: the charge: the lift on its first tick, its push asked for the next", launch_state(game), (LIFT_PUSH, impulse_number("dash_8@0")))
    for step in range(1, 9):  # the charge: a block a tick
        move_to(game, 0, step)
        game.tick()
    game.tick(count=6)
    check("bull rush: 130% to each enemy in the way, once", sorted((name, amount) for _, name, amount in named(game.hits())), sorted((name, b * 1300 // 1000) for name in ("first", "second")))
    near("bull rush: they are carried in front of the player to the end", (*first.pos, *second.pos), (0.5, 64.0, 8.5 + n["RUSH_AHEAD"], 0.5, 64.0, 8.5 + n["RUSH_AHEAD"]))
    move_to(game, 0, 12)
    game.tick(count=3)
    near("bull rush: and left there when it is over", first.pos, (0.5, 64.0, 8.5 + n["RUSH_AHEAD"]))

    # --- Brace: up to 3 s: you block the hits from the front; letting go swings for 100% plus the damage blocked
    game = play("gravis", "brace")
    front, behind = game.mob(0, 2, name="front"), game.mob(0, -2, name="behind")
    game.cast("brace")
    game.tick(count=10)
    check("brace: a hit from the front does nothing, one from behind all its damage", (game.hurt(front), game.hurt(behind)), (0, 100))
    game.tick(count=10)
    at = let_go(game, "brace") + EVENTS["gravis_release"][0]
    game.tick(count=30)
    check("brace: let go, a swing for 100% plus the 100 blocked", (named(game.hits()), game.score("weapons.a.bracing")), ([(at, "front", b + 100)], 0))
    check("brace: no more blocking afterwards, and no effect left", (game.hurt(front), effects(game)), (100, []))
    game = play("gravis", "brace")
    front = game.mob(0, 2, name="front")
    game.cast("brace")
    game.tick(count=n["BRACE_LIMIT"] + 20)
    check("brace left alone: it ends after 3 s with the swing", named(game.hits())[:1], [(n["BRACE_LIMIT"] + EVENTS["gravis_release"][0], "front", b)])
    game = play("gravis", "brace")
    front = game.mob(0, 2, name="front")
    game.cast("brace")
    game.tick(count=5)
    game.player.items.pop("hotbar.0")
    game.check()
    check("brace: the weapon put away, nothing is blocked any more", (game.hurt(front), game.score("weapons.a.bracing")), (100, 0))

    # --- Challenge: every enemy within 10 blocks turns on you for 6 s, and you take 5% less damage for each, up to 40%
    game = play("gravis", "challenge")
    mobs = [game.mob(3, 3, name="a"), game.mob(-4, 2, name="b"), game.mob(0, -9, name="c")]
    game.mob(0, 12, name="far")
    game.cast("challenge")
    shout = 1 + EVENTS["gravis_challenge"][0]
    game.tick(count=shout)
    check("challenge: every enemy within 10 blocks turns on the player", sorted(taunts(game)), sorted((shout, name, "player") for name in "abc"))
    check("challenge: an icon over each of them", [icons(game, mob) for mob in mobs], [["challenged"]] * 3)
    game.tick(count=2)
    check("challenge: 5% less damage for each of the 3", game.hurt(mobs[0]), 85)
    mobs[2].health = 0.0
    game.tick(count=25)
    check("challenge: one of them dead, 5% less for each of the 2 left", game.hurt(mobs[0]), 90)
    game.tick(count=120)
    check("challenge: over after 6 s", (game.hurt(mobs[0]), [icons(game, mob) for mob in mobs[:2]]), (100, [[], []]))
    game = play("gravis", "challenge")
    crowd = [game.mob(side, 3 + row, name=f"{side},{row}") for side in (-2, -1, 0, 1, 2) for row in (0, 1)]
    game.cast("challenge")
    game.tick(count=shout + 2)
    check("challenge: with 10 enemies, 40% less and no more", game.hurt(crowd[0]), 60)

    # --- Fissure: 10 blocks ahead: 140% along it, and the enemies are thrown up
    game = play("gravis", "fissure")
    along = [game.mob(0, 2, name="at 2"), game.mob(0, 6, name="at 6"), game.mob(0, 9.5, name="at 9.5")]
    game.mob(0, 11.5, name="too far"), game.mob(2, 5, name="aside")
    game.cast("fissure")
    at = 1 + EVENTS["gravis_fissure"][0]
    game.tick(count=at)
    check("fissure: 140% to every enemy along 10 blocks", sorted(named(game.hits())), sorted((at, e.name, b * 1400 // 1000) for e in along))
    near("fissure: they are thrown up", [Game.motion(e)[1] for e in along], [n["FISSURE_LIFT"]] * 3)

    # --- Ancestral Totem: a totem for 12 s; every 2 s it slams the ground for 80% within 4 blocks
    game = play("gravis", "ancestral_totem")
    game.mob(0, n["TOTEM_AHEAD"] + 3, name="near it"), game.mob(0, n["TOTEM_AHEAD"] + 5, name="too far")
    game.cast("ancestral_totem")
    planted = 1 + EVENTS["gravis_totem"][0]
    game.tick(count=planted + 1)
    totem = things(game, "weapons.thing")
    near("ancestral totem: it stands in front of the player", totem[0].pos, (0.5, 64.0, 0.5 + n["TOTEM_AHEAD"]))
    game.tick(count=250)
    check("ancestral totem: every 2 s for 12 s, 80% within 4 blocks of it", named(game.hits()), [(planted + 40 * slam, "near it", b * 800 // 1000) for slam in range(1, 7)])
    check("ancestral totem: gone after 12 s", things(game, "weapons.thing"), [])

    # --- Thunderclap: 180% within 6 blocks, then it jumps once from each enemy hit to another within 4 blocks
    game = play("gravis", "thunderclap")
    game.mob(0, 3, name="a"), game.mob(0, 5.5, name="b"), game.mob(0, 8.5, name="c: 3 from b"), game.mob(0, 12, name="d: 3.5 from c")
    game.cast("thunderclap")
    at = 1 + EVENTS["gravis_clap"][0]
    game.tick(count=at)
    check("thunderclap: 180% within 6 blocks, and one jump from an enemy hit to another within 4 blocks, no further", named(game.hits()),
          [(at, name, b * 1800 // 1000) for name in ("a", "b", "c: 3 from b")])
    game = play("gravis", "thunderclap")
    game.mob(0, 3, name="a"), game.mob(1, 3, name="b")
    game.cast("thunderclap")
    game.tick(count=at)
    check("thunderclap: an enemy the clap hit takes no jump", sorted(named(game.hits())), [(at, "a", b * 1800 // 1000), (at, "b", b * 1800 // 1000)])


# =============================================================== Hasta
def flying(game):
    """The projectiles in the air."""
    return [e for e in game.world.entities if "weapons.projectile" in e.tags]


def hasta():
    b, n = PACED["hasta"], numbers("hasta")

    # --- Harpoon: a spear up to 15 blocks for 100%, then you are pulled to the enemy; sneaking, the enemy to you
    for distance, preset in ((4, "pull_5"), (7, "pull_8"), (10, "pull_12")):
        game = play("hasta", "harpoon")
        game.mob(0, distance, name="hooked")
        game.cast("harpoon")
        thrown = 1 + EVENTS["hasta_harpoon"][0]
        at = lands(thrown, distance, n["HARPOON_SPEED"])
        game.tick(count=at)
        check(f"harpoon at {distance} blocks: 100%, and the player is thrown to the enemy ({preset})", (named(game.hits()), launch_state(game)),
              ([(at, "hooked", b)], (LIFT_PUSH, impulse_number(preset))))
        near(f"harpoon at {distance} blocks: the player is turned to it", (game.player.rot[0], game.player.rot[1]), (0.0, -math.degrees(math.atan2(1.74, distance))), 0.05)
        game.tick()
        check("harpoon: the push on the next tick", launch_state(game), (impulse_number(preset), 0))
        game.tick()
        check("harpoon: the push is asked for once", launch_state(game), (0, 0))
    game = play("hasta", "harpoon")
    hooked = game.mob(0, 10, name="hooked")
    game.player.sneaking = True
    game.cast("harpoon")
    game.tick(count=lands(thrown, 10, n["HARPOON_SPEED"]))
    check("harpoon while sneaking: the player stays", (launch_state(game), game.player.rot), ((0, 0), (0.0, 0.0)))
    near("harpoon while sneaking: the enemy is thrown to the player", Game.motion(hooked), (0.0, 0.42, -1.4))
    game = play("hasta", "harpoon")
    game.mob(0, 17, name="too far")
    game.cast("harpoon")
    game.tick(count=40)
    check("harpoon: it flies 15 blocks, no further", (game.hits(), launch_state(game), flying(game)), ([], (0, 0), []))

    # --- Wildfire Trap: goes off when an enemy comes near: 180% within 4 blocks, and the ground burns for 5 s
    game = play("hasta", "wildfire_trap")
    game.cast("wildfire_trap")
    game.tick(count=45)
    traps = things(game, "weapons.thing")
    check("wildfire trap: thrown, it lies on the ground in front of the player", (len(traps), traps[0].pos[1] if traps else None, bool(traps) and traps[0].pos[2] > 3), (1, 64.0, True))
    check("wildfire trap: with nobody near, nothing happens", game.hits(), [])
    x, _, z = traps[0].pos
    for name, away in (("on it", 1.0), ("near it", 3.5), ("too far", 5.0)):
        mob = game.mob(0, 0, name=name)
        mob.pos = (x, 64.0, z + away)
    burning = [e for e in game.world.entities if getattr(e, "name", "") in ("on it", "near it")]
    game.tick()
    sprung = game.world.tick
    check("wildfire trap: an enemy on it sets it off: 180% within 4 blocks", sorted(named(game.hits())), sorted((sprung, name, b * 1800 // 1000) for name in ("on it", "near it")))
    game.tick(count=12)
    check("wildfire trap: the ground burns: the enemies on it are on fire", [str(e.nbt.get("Fire")) for e in burning], ["40s", "40s"])
    check("wildfire trap: the trap is gone, the fire is there", len(things(game, "weapons.thing")), 1)
    game.tick(count=n["FIRE_TICKS"])
    check("wildfire trap: after 5 s the fire is out", (things(game, "weapons.thing"), effects(game)), ([], []))
    game = play("hasta", "wildfire_trap")
    game.mob(0, 3, name="in the way")
    game.cast("wildfire_trap")
    game.tick(count=40)
    check("wildfire trap thrown at an enemy: the trap deals nothing by itself, it goes off under it", [(name, amount) for _, name, amount in named(game.hits())], [("in the way", b * 1800 // 1000)])

    # --- Spearfield: 4 blocks wide for 8 s: an enemy takes 50% for each block it walks through
    game = play("hasta", "spearfield")
    walker, still = game.mob(0, 1.0, name="walker"), game.mob(1, n["FIELD_AHEAD"], name="still")
    game.cast("spearfield")
    planted = 1 + EVENTS["hasta_field"][0]
    game.tick(count=planted + 2)
    field = [e for e in things(game, "weapons.thing") if e.nbt.getCompoundOrEmpty("item").getCompoundOrEmpty("components").getStringOr("minecraft:item_model", "").endswith("circle_nature_ground")]
    near("spearfield: it lies in front of the player", field[0].pos if field else None, (0.5, 64.0, 0.5 + n["FIELD_AHEAD"]))
    for _ in range(14):  # 3.5 blocks through it, a quarter of a block a tick
        walker.pos = (walker.pos[0], walker.pos[1], walker.pos[2] + 0.25)
        game.tick()
    check("spearfield: 50% for each block walked in it, nothing to an enemy that stands still", [(name, amount) for _, name, amount in named(game.hits())], [("walker", b * 500 // 1000)] * 3)
    game.tick(count=n["FIELD_TICKS"])
    check("spearfield: gone after 8 s", things(game, "weapons.thing"), [])

    # --- Reap: half a circle 5 blocks wide for 160%; each enemy hit gives a soul
    game = play("hasta", "reap")
    game.mob(0, 2, name="front"), polar(game, 80, 2), game.mob(0, -2, name="behind"), game.mob(0, 4, name="too far")
    game.cast("reap")
    at = 1 + EVENTS["hasta_reap"][0]
    game.tick(count=at)
    check("reap: 160% to the enemies in half a circle 5 blocks wide", sorted(named(game.hits())), sorted((at, name, b * 1600 // 1000) for name in ("front", "80deg")))
    check("reap: a soul for each enemy hit, shown over the player", (game.score("weapons.a.souls"), len(things(game, "weapons.soul"))), (2, 2))
    game = play("hasta", "reap")
    for angle in range(-75, 76, 25):
        polar(game, angle, 2)
    game.cast("reap")
    game.tick(count=at)
    check(f"reap: 7 enemies hit, {n['SOULS_MOST']} souls at most", (len(game.hits()), game.score("weapons.a.souls"), len(things(game, "weapons.soul"))), (7, n["SOULS_MOST"], n["SOULS_MOST"]))
    game.player.items.pop("hotbar.0")
    game.check()
    check("reap: the souls go when the weapon is put away", (game.score("weapons.a.souls"), things(game, "weapons.soul")), (0, []))

    # --- Death Grip: pull an enemy within 15 blocks; it takes 100% and your next hit on it is a critical hit
    game = play("hasta", "death_grip")
    gripped = game.mob(0, 10, name="gripped")
    game.cast("death_grip")
    at = 1 + EVENTS["hasta_grip"][0]
    game.tick(count=at)
    check("death grip: 100% to the enemy looked at", named(game.hits()), [(at, "gripped", b)])
    near("death grip: it is thrown to the player", Game.motion(gripped), (0.0, 0.42, -1.4))
    check("death grip: an icon over it, nothing of the aim left", (icons(game, gripped), game.markers()), (["grip"], []))
    game.tick()
    chain = sorted((e for e in things(game, "weapons.thing") if model_of(e) == "weapons:thing/chain_shadow"), key=lambda e: e.pos[2])
    reach = math.dist((0.5, 65.1, 0.5), gripped.pos)
    check("death grip: a chain between the two, a length for each block", len(chain), int(reach + 0.5))
    near("death grip: the lengths end to end from the chest of the player towards the enemy", [math.dist((0.5, 65.1, 0.5), e.pos) for e in chain], [place + 0.5 for place in range(int(reach + 0.5))], 0.01)
    near("death grip: every length is on the line to the chest of the enemy (CHEST_DROP under its eyes, not its eyes), turned along it",
         [value for e in chain for value in (*towards((0.5, 65.1, 0.5), e.pos), *look_of(e.rot))], [value for _ in chain for value in towards((0.5, 65.1, 0.5), chest_of(gripped)) * 2], 0.002)
    gripped.pos = (0.5, 64.0, 3.5)
    game.tick(count=2)
    check("death grip: the enemy nearer, the chain shorter", len([e for e in things(game, "weapons.thing") if model_of(e) == "weapons:thing/chain_shadow"]), 3)
    game.tick(count=n["GRIP_CHAIN"])
    check("death grip: the chain is gone after GRIP_CHAIN ticks", [e for e in things(game, "weapons.thing") if model_of(e) == "weapons:thing/chain_shadow"], [])
    gripped.pos = (0.5, 64.0, 10.5)
    move_to(game, 0, 8)
    swing(game)
    swing(game)
    check("death grip: the next hit on it is a critical hit, the one after is not", (amounts(game, "gripped")[1:], icons(game, gripped)), ([b * CRIT // 1000, b], []))
    game = play("hasta", "death_grip")
    game.mob(0, 17, name="too far")
    game.cast("death_grip")
    game.tick(count=at + 3)
    check("death grip: nothing beyond 15 blocks", (game.hits(), game.markers()), ([], []))
    # an enemy no taller than a block (a wolf): the chain goes to its eyes, which are in its body
    game = play("hasta", "death_grip")
    short = Entity("wolf", (0.5, 64.0, 6.5), health=1000000.0)
    short.name = "short"
    game.world.entities.append(short)
    game.player.rot = (0.0, math.degrees(math.atan2(game.player.eye - short.height / 2, 6.0)))  # looking down at it
    game.cast("death_grip")
    game.tick(count=at + 1)
    chain = [e for e in things(game, "weapons.thing") if model_of(e) == "weapons:thing/chain_shadow"]
    near("death grip: the chain goes to the eyes of an enemy no taller than a block", [value for e in chain for value in look_of(e.rot)],
         [value for _ in chain for value in towards((0.5, 65.1, 0.5), chest_of(short))], 0.002)
    check("death grip: and that enemy is gripped", (hit_names(game), len(chain) > 0), ([("short", b)], True))

    # --- Soul Rend: a skull that seeks an enemy: 100% plus 60% for each soul, and a third of it heals you
    for souls in (0, 3):
        game = play("hasta", "soul_rend")
        target = game.mob(0, 8, name="target")
        game.world.set_score(game.player, "weapons.a.souls", souls)
        health = game.score("weapons.max_hp") // 2
        game.world.set_score(game.player, "weapons.hp", health)
        game.cast("soul_rend")
        game.tick(count=1 + EVENTS["hasta_rend"][0])
        target.pos = (target.pos[0] - 3.0, target.pos[1], target.pos[2])  # it steps aside: the skull follows
        game.tick(count=30)
        dealt = b * (1000 + 600 * souls) // 1000
        check(f"soul rend with {souls} souls: 100% plus 60% each, the souls are spent, a third heals the player", ([amount for _, _, amount in named(game.hits())], game.score("weapons.a.souls"), game.score("weapons.hp") - health),
              ([dealt], 0, dealt // 3))
        check("soul rend: nothing is left flying", flying(game), [])
    game = play("hasta", "soul_rend")
    target = game.mob(0, 8, name="target")
    game.cast("soul_rend")
    game.tick(count=1 + EVENTS["hasta_rend"][0] + 1)
    skull = flying(game)
    near("soul rend: the skull flies at the chest of the enemy, CHEST_DROP under its eyes, not at its eyes",
         look_of(skull[0].rot) if skull else None, towards(skull[0].pos, chest_of(target)) if skull else (), 0.002)

    # --- Riptide: thrown 10 blocks forward, twice as far in water or in the rain; enemies on the way take 120%
    for label, wet, preset in (("on dry land", {}, "fly_10"), ("in water", {"water": True}, "fly_20"), ("in the rain", {"rain": True}, "fly_20"), ("in the rain under a roof", {"rain": True, "roof": True}, "fly_10")):
        game = play("hasta", "riptide")
        game.player.in_water = wet.get("water", False)
        game.world.raining, game.world.roofed = wet.get("rain", False), wet.get("roof", False)
        game.cast("riptide")
        game.tick()
        check(f"riptide {label}: the push ({preset}), after the lift", launch_state(game), (LIFT_PUSH, impulse_number(preset)))
    game = play("hasta", "riptide")
    game.mob(0, 5, name="on the way"), game.mob(4, 5, name="aside")
    game.cast("riptide")
    game.tick()
    for step in range(1, 9):
        move_to(game, 0, 1.25 * step)
        game.tick()
    game.tick(count=8)
    check("riptide: 120% to the enemies on the way, once", [(name, amount) for _, name, amount in named(game.hits())], [("on the way", b * 1200 // 1000)])

    # --- Whirlpool: 5 blocks wide for 6 s where you look: it drags the enemies to its centre, 50% each second
    game = play("hasta", "whirlpool")
    inside, outside = game.mob(1.5, n["POOL_RANGE"], name="in it"), game.mob(3.5, n["POOL_RANGE"], name="out of it")
    game.cast("whirlpool")
    opened = 1 + EVENTS["hasta_pool"][0]
    game.tick(count=opened + 2)
    pool = things(game, "weapons.thing")
    near("whirlpool: on the ground where the player looks", pool[0].pos if pool else None, (0.5, 64.0, 0.5 + n["POOL_RANGE"]))
    check("whirlpool: an enemy in it is dragged to its centre, one outside is not", (sign(Game.motion(inside)[0]), Game.motion(outside)), (1, None))
    game.tick(count=n["POOL_TICKS"] + 15)
    check("whirlpool: 50% each second for 6 s", named(game.hits()), [(opened + 20 * second, "in it", b * 500 // 1000) for second in range(1, 7)])
    check("whirlpool: gone afterwards", (things(game, "weapons.thing"), effects(game)), ([], []))

    # --- Storm Lance: 150%, then it jumps to up to 4 more enemies within 5 blocks of each other, 20% weaker at each jump
    game = play("hasta", "storm_lance")
    for place in range(6):
        game.mob(0, 6 + 4 * place, name=f"enemy {place}")
    game.cast("storm_lance")
    thrown = 1 + EVENTS["hasta_lance"][0]
    game.tick(count=thrown + 10)
    at, wanted, damage = lands(thrown, 6), [], b * 1500 // 1000
    for place in range(5):
        wanted.append((at, f"enemy {place}", damage))
        damage = damage * 800 // 1000
    check("storm lance: 150%, then 4 jumps to the nearest enemy within 5 blocks, each 20% weaker", named(game.hits()), wanted)
    game = play("hasta", "storm_lance")
    game.mob(0, 6, name="alone"), game.mob(0, 12, name="6 away")
    game.cast("storm_lance")
    game.tick(count=thrown + 10)
    check("storm lance: no jump further than 5 blocks", [name for _, name, _ in named(game.hits())], ["alone"])


# =============================================================== Telum
def hit_names(game):
    """(enemy, damage) of every hit, in order."""
    return [(name, amount) for _, name, amount in named(game.hits())]


def telum():
    b, n = PACED["telum"], numbers("telum")

    # --- Piercing Shot: an arrow through every enemy in its path for 150%
    game = play("telum", "piercing_shot")
    for distance in (4, 8, 12):
        game.mob(0, distance, name=f"at {distance}")
    game.cast("piercing_shot")
    game.tick(count=12)
    check("piercing shot: 150% to every enemy in its path", named(game.hits()), [(lands(1, distance), f"at {distance}", b * 1500 // 1000) for distance in (4, 8, 12)])

    # --- Sniper's Mark: marked for 10 s; an arrow that hits it splits towards up to 3 enemies behind it, 60% each
    game = play("telum", "sniper_s_mark")
    marked = game.mob(0, 8, name="marked")
    game.mob(0, 11, name="behind 1"), game.mob(1, 13, name="behind 2"), game.mob(-2, 12, name="behind 3"), game.mob(0, 16, name="a fourth"), game.mob(6, 8, name="beside")
    game.cast("sniper_s_mark")
    game.tick()
    check("sniper's mark: casting starts its move, the bow held out and pointing", [move for _, move in game.moves()], ["telum_mark"])
    check("sniper's mark: the enemy looked at is marked, nothing of the aim is left", (icons(game, marked), game.markers(), game.hits()), (["sniper"], [], []))
    swing(game)
    check("sniper's mark: an arrow that hits it also hits the 3 enemies nearest behind it for 60%", sorted(hit_names(game)),
          sorted([("marked", b), *[(f"behind {place}", b * 600 // 1000) for place in (1, 2, 3)]]))
    game.tick(count=200)
    before = len(game.hits())
    swing(game)
    check("sniper's mark: after 10 s an arrow hits it alone", (hit_names(game)[before:], icons(game, marked)), ([("marked", b)], []))

    # --- Barrage: 5 arrows one after the other at the same point, 70% each
    game = play("telum", "barrage")
    game.mob(0, 6, name="target")
    game.cast("barrage")
    game.tick()
    game.player.rot = (70.0, 0.0)  # the archer looks away: the arrows go where the barrage was aimed
    game.tick(count=30)
    check("barrage: 5 arrows, each for 70%, at the point looked at when it started", hit_names(game), [("target", b * 700 // 1000)] * 5)
    check("barrage: one after the other", [tick for tick, _ in game.moves()] + sorted({tick for tick, _, _ in named(game.hits())}), [1] + [lands(shot, 6) for shot in (1, 3, 5, 7, 9)])
    check("barrage: nothing is left of it", (things(game, "weapons.thing"), flying(game)), ([], []))

    # --- Call Wolf: a wolf for 30 s with 50% of your damage; it goes for whatever your arrows hit
    game = play("telum", "call_wolf")
    prey = game.mob(0, 8, name="prey")
    game.cast("call_wolf")
    game.tick()
    check("call wolf: casting starts its move, the bow raised in a call", [move for _, move in game.moves()], ["telum_call"])
    wolves = things(game, "weapons.wolf")
    check("call wolf: a wolf, tamed by the archer, whose own bite deals nothing", [(e.type, str(e.nbt.get("Owner")), e.attributes.get("minecraft:attack_damage")) for e in wolves],
          [("minecraft:wolf", f"[I;{game.player.number},0,0,0]", 0.0)])
    game.cast("call_wolf")
    game.tick()
    check("call wolf: one at a time", len(things(game, "weapons.wolf")), 1)
    wolf = things(game, "weapons.wolf")[0]
    swing(game)
    check("call wolf: it is sent on what an arrow of the archer hits, made angry and never hit itself", ([(who, at) for _, who, at in angers(game)], taunts(game)), ([("wolf", "prey")], []))
    wolf.pos = (prey.pos[0], prey.pos[1], prey.pos[2] - 1.5)  # the wolf reaches its prey
    start = len(game.hits())
    game.tick(count=2 * n["WOLF_EVERY"] + 5)
    bites = named(game.hits())[start:]
    check("call wolf: on its prey it deals 50% of the archer's damage, every WOLF_EVERY ticks", ([(name, amount) for _, name, amount in bites], [later - earlier for (earlier, _, _), (later, _, _) in zip(bites, bites[1:])]),
          ([("prey", b * 500 // 1000)] * 3, [n["WOLF_EVERY"]] * 2))
    game.tick(count=n["WOLF_TICKS"])
    check("call wolf: gone after 30 s", things(game, "weapons.wolf"), [])
    game = play("telum", "call_wolf")
    game.cast("call_wolf")
    game.tick(count=3)
    game.player.items.pop("hotbar.0")
    game.check()
    check("call wolf: it goes when the bow is put away", things(game, "weapons.wolf"), [])

    # --- Hawk Strike: 180% on the enemy looked at within 30 blocks, then for 8 s it takes 20% more from your arrows
    game = play("telum", "hawk_strike")
    prey = game.mob(0, 12, name="prey")
    game.cast("hawk_strike")
    game.tick()
    check("hawk strike: casting starts its move, the bow swung up and forward", [move for _, move in game.moves()], ["telum_hawk"])
    hawks = things(game, "weapons.hawk")
    check("hawk strike: a hawk over the archer, already on its way", (len(hawks), bool(hawks) and hawks[0].pos[1] > 67.0 and math.dist(hawks[0].pos[::2], (0.5, 0.5)) <= n["HAWK_SPEED"]), (1, True))
    game.tick(count=20)
    check("hawk strike: it dives on the enemy for 180%", (hit_names(game), icons(game, prey)), ([("prey", b * 1800 // 1000)], ["harried"]))
    near("hawk strike: then it circles over it", (math.dist(hawks[0].pos[::2], prey.pos[::2]), hawks[0].pos[1] - prey.pos[1]), (1.6, 2.8), 0.05)
    check("hawk strike: a 3D model, level while it circles", (model_of(hawks[0]), hawks[0].rot[1]), ("weapons:thing/hawk", 0.0))
    swing(game)
    check("hawk strike: an arrow of the archer deals 20% more to it", hit_names(game)[-1], ("prey", b * 1200 // 1000))
    game.tick(count=n["HARRY_TICKS"])
    swing(game)
    check("hawk strike: after 8 s the hawk is gone and the arrow is plain", (hit_names(game)[-1], things(game, "weapons.hawk"), icons(game, prey)), (("prey", b), [], []))
    game = play("telum", "hawk_strike")
    game.mob(0, 33, name="too far")
    game.cast("hawk_strike")
    game.tick(count=3)
    check("hawk strike: no hawk without an enemy within 30 blocks", (things(game, "weapons.hawk"), game.markers()), ([], []))

    # --- Kill Command: every pet of yours leaps on your target at once, each for 250% of its damage
    game = play("telum", "kill_command", ["call_wolf", "hawk_strike"])
    prey = game.mob(0, 10, name="prey")
    game.cast("call_wolf")
    game.tick()
    game.cast("hawk_strike")
    game.tick(count=20)
    start = len(game.hits())
    game.cast("kill_command")
    game.tick()
    check("kill command: casting starts its move, the bow cut down at the target", game.moves()[-1][1], "telum_command")
    check("kill command: the wolf and the hawk each deal 250% of their damage (the wolf's 50%, the hawk's taken as the same)", named(game.hits())[start:],
          [(game.world.tick, "prey", b * 1250 // 1000)] * 2)
    wolf = things(game, "weapons.wolf")[0]
    check("kill command: the wolf is on the prey", (round(math.dist(wolf.pos, prey.pos), 2), getattr(wolf, "target", None) is prey, taunts(game)), (1.2, True, []))
    game = play("telum", "kill_command")
    game.mob(0, 10, name="prey")
    game.cast("kill_command")
    game.tick(count=3)
    check("kill command: nothing without a pet", (game.hits(), game.markers()), ([], []))

    # --- Explosive Arrow: sticks, explodes after 1.5 s for 160% within 3 blocks; each more arrow on the same target adds 30%
    for arrows, factor in ((1, 1600), (2, 1900), (3, 2200)):
        game = play("telum", "explosive_arrow")
        carrier = game.mob(0, 6, name="carrier")
        game.mob(2, 6, name="next to it"), game.mob(5, 6, name="too far")
        for _ in range(arrows):
            game.cast("explosive_arrow")
            game.tick(count=6)
        stuck = lands(1, 6)
        check(f"explosive arrow, {arrows}: the arrow deals nothing, one bomb sits on the enemy", (game.hits(), len(things(game, "weapons.bomb"))), ([], 1))
        game.tick(count=30)
        check(f"explosive arrow, {arrows}: 1.5 s after the first, {factor // 10}% within 3 blocks", sorted(named(game.hits())),
              sorted((stuck + n["BOMB_FUSE"], name, b * factor // 1000) for name in ("carrier", "next to it")))
        check("explosive arrow: nothing is left", (things(game, "weapons.thing"), flying(game)), ([], []))
    game = play("telum", "explosive_arrow")
    game.player.rot = (0.0, 30.0)  # at the ground, a few blocks ahead
    game.cast("explosive_arrow")
    game.tick(count=8)
    bombs = things(game, "weapons.bomb")
    check("explosive arrow: on a block it sticks where it hit", (len(bombs), bool(bombs) and 64.0 <= bombs[0].pos[1] < 64.6), (1, True))
    mob = game.mob(0, 0, name="near the bomb")
    mob.pos = (bombs[0].pos[0] + 1.0, 64.0, bombs[0].pos[2] + 1.0)
    game.tick(count=30)
    check("explosive arrow: and explodes there", hit_names(game), [("near the bomb", b * 1600 // 1000)])

    # --- Ballista: stands 15 s and shoots your main attack at the nearest enemy within 20 blocks; up to 2 at a time
    game = play("telum", "ballista")
    game.mob(0, 10, name="near"), game.mob(3, 14, name="further")
    game.cast("ballista")
    game.tick()
    check("ballista: casting starts its move, the bow brought down in front", [move for _, move in game.moves()], ["telum_build"])
    built = things(game, "weapons.ballista")
    near("ballista: it stands in front of the archer", built[0].pos if built else None, (0.5, 64.0, 0.5 + n["BALLISTA_AHEAD"]))
    if not flying(game):
        game.tick()
    shot_at = game.world.tick
    check("ballista: a 3D model; its bolt is seen flying", (model_of(built[0]), [model_of(e) for e in flying(game)]), ("weapons:thing/ballista", ["weapons:thing/ballista_bolt"]))
    game.tick(count=n["BALLISTA_EVERY"] - 1)
    check("ballista: after a shot its string is seen sprung (frame 1), then wound back (2), then loaded again (0)",
          frames_shown(game, built[0]), [(shot_at, 1), (shot_at + n["BALLISTA_SPRUNG"], 2), (shot_at + n["BALLISTA_WOUND"], 0)])
    game.tick(count=n["BALLISTA_TICKS"] + 20)
    shots = n["BALLISTA_TICKS"] // n["BALLISTA_EVERY"]
    check("ballista: for 15 s, every BALLISTA_EVERY ticks, an arrow of the archer's weapon at the nearest enemy", hit_names(game), [("near", b)] * shots)
    check("ballista: gone after 15 s", things(game, "weapons.ballista"), [])
    game = play("telum", "ballista")
    for place in range(3):
        move_to(game, 0, 5 * place)
        game.cast("ballista")
        game.tick(count=3)
    near("ballista: 2 at most: a third takes the place of the oldest", sorted(e.pos[2] for e in things(game, "weapons.ballista")), [5.5 + n["BALLISTA_AHEAD"], 10.5 + n["BALLISTA_AHEAD"]])
    game = play("telum", "ballista")
    game.mob(0, 24, name="out of range")
    game.cast("ballista")
    game.tick(count=60)
    check("ballista: it does not shoot further than 20 blocks", (game.hits(), flying(game)), ([], []))
    game = play("telum", "ballista")
    game.mob(5, 5, name="to the right")
    game.cast("ballista")
    game.tick(count=2)
    near("ballista: it turns to the enemy it shoots at", things(game, "weapons.ballista")[0].rot, (math.degrees(math.atan2(5, 5 - n["BALLISTA_AHEAD"])), 0.0), 0.01)

    # --- Pack Volley (moveset): every fourth shot, your pets leap at once on the target of your arrow
    game = Game("test_telum", nodes=["pack_volley", "call_wolf"])
    prey = game.mob(0, 8, name="prey")
    game.cast("call_wolf")
    game.tick()
    wolf = things(game, "weapons.wolf")[0]
    cd = cooldown_ticks()[game.score("weapons.speed_tier")]
    game.tick(hold=True, count=3 * cd + 1)
    game.tick(count=6)
    leaps = [(tick, amount) for tick, _, amount in named(game.hits()) if amount == b * n["WOLF_FACTOR"] // 1000]
    arrows = [tick for tick, _, amount in named(game.hits()) if amount == b]
    check("pack volley: on the fourth shot, where the arrow hits, the wolf leaps on the enemy for its own damage", (len(arrows), [tick for tick, _ in leaps], round(math.dist(wolf.pos, prey.pos), 2)),
          (4, arrows[3:], 1.2))
    check("pack volley: that arrow is still an arrow (after the leap it sends the wolf again)", (str(wolf.nbt.get("anger_end_time")), taunts(game)), (f"{arrows[3] + n['WOLF_ANGER']}L", []))
    game = Game("test_telum", nodes=["pack_volley"])
    game.mob(0, 8, name="prey")
    game.tick(hold=True, count=3 * cd + 1)
    game.tick(count=6)
    check("pack volley without a pet: four plain arrows", [amount for _, _, amount in named(game.hits())], [b] * 4)

    # --- Whistling Arrow (moveset): sneaking, an arrow of no damage; your pets and every enemy within 6 blocks of where it lands turn to that point
    m = numbers("telum", "move")
    game = Game("test_telum", nodes=["whistling_arrow", "call_wolf", "hawk_strike"])
    prey = game.mob(0, 12, name="prey")
    game.cast("call_wolf")
    game.tick()
    game.cast("hawk_strike")
    game.tick(count=20)
    hawk = things(game, "weapons.hawk")[0]
    struck, beside, away = game.mob(8, 0, name="struck"), game.mob(8, 4, name="beside"), game.mob(8, 8, name="away")
    game.player.rot = (90.0, 0.0)  # to the right, at `struck`
    game.player.sneaking = True
    start, combo = len(game.hits()), game.score("weapons.combo")
    game.tick(hold=True)
    game.tick(count=8)
    game.player.sneaking = False
    lures = things(game, "weapons.lure")
    check("whistling arrow: sneaking, an arrow that deals nothing and is not a shot for the counts", (game.moves()[-1][1], game.hits()[start:], game.score("weapons.combo") - (combo or 0)), ("telum_whistle", [], 0))
    check("whistling arrow: a lure where it stops, a mannequin too small to be in the way", ([(e.type, e.attributes.get("minecraft:scale")) for e in lures], bool(lures) and math.dist(lures[0].pos[::2], struck.pos[::2]) <= 1.0),
          ([("minecraft:mannequin", 0.1)], True))
    check("whistling arrow: the enemies within 6 blocks of it turn on it, the wolf is sent on it", (sorted((who, by) for _, who, by in taunts(game)), [(who, at) for _, who, at in angers(game)][-1:]),
          ([("beside", "mannequin"), ("struck", "mannequin")], [("wolf", "mannequin")]))
    near("whistling arrow: the hawk circles over it", (math.dist(hawk.pos[::2], lures[0].pos[::2]), hawk.pos[1] - lures[0].pos[1]), (1.6, 2.8), 0.05)
    game.tick(count=m["WHISTLE_TICKS"])
    check("whistling arrow: the lure goes after WHISTLE_TICKS", things(game, "weapons.lure"), [])
    near("whistling arrow: then the hawk is back over its prey", (math.dist(hawk.pos[::2], prey.pos[::2]), hawk.pos[1] - prey.pos[1]), (1.6, 2.8), 0.05)
    game = Game("test_telum", nodes=["whistling_arrow"])
    game.mob(0, 8, name="struck")
    game.player.sneaking = True
    swing(game)
    first = things(game, "weapons.lure")
    swing(game)
    check("whistling arrow: one lure at a time, the new one in the place of the old", (len(first), len(things(game, "weapons.lure")), bool(first) and first[0] in game.world.entities, game.hits()), (1, 1, False, []))
    game = Game("test_telum", nodes=["whistling_arrow"])
    game.player.rot = (0.0, -60.0)  # at the sky
    game.player.sneaking = True
    game.tick(hold=True)
    game.tick(count=80)
    check("whistling arrow: no lure when it stops nowhere", (things(game, "weapons.lure"), game.markers()), ([], []))

    # --- Blast Mine: sticks where it lands; sneak to set off all your mines, each for 200% within 4 blocks; up to 4 at a time
    game = play("telum", "blast_mine")
    game.cast("blast_mine")
    game.tick(count=40)
    mines = things(game, "weapons.blast_mine")
    check("blast mine: thrown, it stays where it lands", (len(mines), game.hits()), (1, []))
    mob = game.mob(0, 0, name="near the mine")
    mob.pos = (mines[0].pos[0] + 2.0, 64.0, mines[0].pos[2] + 2.0)
    far = game.mob(0, 0, name="too far")
    far.pos = (mines[0].pos[0], 64.0, mines[0].pos[2] + 5.0)
    game.tick(count=5)
    check("blast mine: it waits for the archer", game.hits(), [])
    game.player.sneaking = True
    game.tick()
    check("blast mine: the archer sneaks: 200% within 4 blocks", (named(game.hits()), things(game, "weapons.blast_mine")), ([(game.world.tick, "near the mine", b * 2000 // 1000)], []))
    game = play("telum", "blast_mine")
    for turn in range(5):
        game.player.rot = (float(-60 + 30 * turn), 0.0)
        game.cast("blast_mine")
        game.tick(count=40)
    check("blast mine: 4 at most", len(things(game, "weapons.blast_mine")), n["MINE_MOST"])
    game.mob(0, 0, name="in the middle")
    game.player.sneaking = True
    game.tick()
    check("blast mine: they all go off at once", things(game, "weapons.blast_mine"), [])


# =============================================================== Focus
def focus():
    b, n = PACED["focus"], numbers("focus")
    from game.world import Entity

    # --- Fireball: bursts where it hits: 140% within 3 blocks
    game = play("focus", "fireball")
    game.mob(0, 8, name="hit"), game.mob(2, 8, name="2 beside"), game.mob(5, 8, name="5 beside")
    game.cast("fireball")
    thrown = 1 + EVENTS["focus_fireball"][0]
    at = lands(thrown, 8, n["FIREBALL_SPEED"])
    game.tick(count=at + 2)
    check("fireball: 140% within 3 blocks of where it hits", sorted(named(game.hits())), sorted((at, name, b * 1400 // 1000) for name in ("hit", "2 beside")))
    check("fireball: the burst is shown", shown(game, at) >= 2, True)

    # --- Flame Wall: 7 blocks wide for 6 s; enemies that touch it burn for 3 s, 60% each second; your projectiles through it deal 30% more
    game = play("focus", "flame_wall")
    game.mob(2, n["WALL_AHEAD"], name="in it"), game.mob(4.5, n["WALL_AHEAD"], name="beside it")
    game.cast("flame_wall")
    raised = 1 + EVENTS["focus_wall"][0]
    game.tick(count=raised + 1)
    flames = [e for e in things(game, "weapons.thing") if e.nbt.contains("item")]
    near("flame wall: 7 flames side by side across the view", sorted(e.pos[0] for e in flames), [0.5 + side for side in range(-3, 4)])
    near("flame wall: in front of the player", sorted({e.pos[2] for e in flames}), [0.5 + n["WALL_AHEAD"]])
    game.tick(count=n["WALL_TICKS"] + 70)
    lit = raised + 1  # the wall sets fire to what touches it from its first tick
    check("flame wall: an enemy that stays in it burns 60% each second, for 3 s after the wall is gone too", named(game.hits()), [(lit + 20 * second, "in it", b * 600 // 1000) for second in range(1, 7)])
    check("flame wall: nothing is left of it", (things(game, "weapons.thing"), effects(game)), ([], []))
    game = play("focus", "flame_wall")
    crossing = game.mob(0, n["WALL_AHEAD"], name="crossing")
    game.cast("flame_wall")
    game.tick(count=raised + 1)
    crossing.pos = (crossing.pos[0], 64.0, crossing.pos[2] + 3.0)  # it walks out of the wall
    game.tick(count=100)
    check("flame wall: an enemy that crossed it burns for 3 s", hit_names(game), [("crossing", b * 600 // 1000)] * 3)
    # a burning enemy shows it (landryl/abilities.py FLICKER_*): small flames on its body, each
    # just outside its box, its foot between the enemy's feet and its head, a flame and the
    # next on different sides, a few at a time from the first tick of the burn, the last gone
    # when the burn is; whatever the size of the enemy
    for kind in ("zombie", "cow", "wolf"):
        game = play("focus", "flame_wall")
        burning = Entity(kind, (game.player.pos[0], game.player.pos[1], game.player.pos[2] + n["WALL_AHEAD"]), health=1000000.0)
        game.world.entities.append(burning)
        game.cast("flame_wall")
        game.tick(count=raised + 1)
        burning.pos = (burning.pos[0], 64.0, burning.pos[2] + 3.0)  # out of the wall: one burn
        lit_at, alive = game.world.tick, []
        for _ in range(n["BURN_TICKS"] + 1):
            game.tick()
            alive.append(sum(1 for effect in effects(game) if model_of(effect).endswith("flame_fire_stand")))
        places = [at for effect, at in effects_made(game, lit_at) if model_of(effect).endswith("flame_fire_stand")]
        beside = [math.hypot(at[0] - burning.pos[0], at[2] - burning.pos[2]) - burning.width / 2 for at in places]
        turns = [math.degrees(math.atan2(at[0] - burning.pos[0], at[2] - burning.pos[2])) for at in places]
        apart = [abs((one - other + 180) % 360 - 180) for one, other in zip(turns, turns[1:])]
        check(f"flame wall: a burning {kind} shows a flame every {FLICKER_EVERY} ticks until {FLICKER_LIFE} ticks before the burn ends, {FLICKER_LIFE // FLICKER_EVERY} at a time at most, one from the first tick, none when the burn is over",
              (len(places), max(alive), alive[0], alive[-1]), ((n["BURN_TICKS"] - FLICKER_LIFE) // FLICKER_EVERY + 1, FLICKER_LIFE // FLICKER_EVERY, 1, 0))
        check(f"flame wall: the flames of a burning {kind} stand just outside its body (0.3 blocks at most), between its feet and its head, a flame and the next on different sides",
              (all(0 < gap <= 0.3 for gap in beside), all(0 <= at[1] - burning.pos[1] <= burning.height for at in places), all(turn > 90 for turn in apart)), (True, True, True))
    for wall, factor in ((True, 1300), (False, 1000)):
        game = play("focus", "flame_wall")
        game.mob(0, 9, name="beyond")
        if wall:
            game.cast("flame_wall")
        game.tick(count=raised + 5)
        swing(game)
        check(f"flame wall: a bolt of its owner {'through it deals 30% more' if wall else 'without it is plain'}", hit_names(game), [("beyond", b * factor // 1000)])

    # --- Incinerate: a cone 6 blocks long, 50% four times a second, growing to 100% over 3 s;
    # it goes on by itself to its limit, or until its key is pressed again
    for pressed in (40, None):
        game = play("focus", "incinerate")
        game.mob(0, 4, name="in the cone"), game.mob(0, 7.5, name="too far"), game.mob(4, 2, name="beside")
        game.cast("incinerate")
        last = n["INCINERATE_LIMIT"] - 1
        if pressed:
            game.tick(count=pressed)
            last = let_go(game, "incinerate") - 1
        game.tick(count=n["INCINERATE_LIMIT"] + 30)
        wanted = [(tick, "in the cone", b * (500 + 500 * min(tick, 60) // 60) // 1000) for tick in range(5, last + 1, 5)]
        check(f"incinerate {f'let go after {pressed} ticks' if pressed else 'left alone'}: a hit every 5 ticks, from 50% up to 100% after 3 s, {len(wanted)} in all", named(game.hits()), wanted)
    check("incinerate: no attack of the weapon starts while it goes on", [move for _, move in game.moves()], ["focus_pour"])

    # --- Arcane Missiles: 5 missiles a second that seek the enemy you look at, 35% each; they
    # go on by themselves to the limit, or until the key is pressed again
    game = play("focus", "arcane_missiles")
    game.mob(0, 8, name="target")
    game.cast("arcane_missiles")
    game.tick(count=n["MISSILES_LIMIT"] + 30)
    fired = len(range(1, n["MISSILES_LIMIT"], 4))
    check(f"arcane missiles left alone: 5 a second for 5 s, {fired} missiles, each seeks the enemy looked at for 35%", (fired, hit_names(game)), (n["MISSILES_LIMIT"] // 4, [("target", b * 350 // 1000)] * fired))
    check("arcane missiles: nothing is left flying", flying(game), [])
    game = play("focus", "arcane_missiles")
    game.mob(0, 8, name="target")
    game.cast("arcane_missiles")
    game.tick(count=40)
    fired = len(range(1, let_go(game, "arcane_missiles"), 4))
    game.tick(count=30)
    check(f"arcane missiles, the key pressed again after 40 ticks: {fired} missiles, then no more", hit_names(game), [("target", b * 350 // 1000)] * fired)
    game = play("focus", "arcane_missiles")
    game.cast("arcane_missiles")
    game.tick(count=8)
    check("arcane missiles with no enemy looked at: they fly straight ahead", sorted(round(e.rot[0], 1) for e in flying(game)), [0.0, 0.0])

    # --- Blink: teleport 10 blocks where you look; an image stays for 3 s, and the enemies attack it
    game = play("focus", "blink")
    game.mob(0, 5, name="in the way"), game.mob(6, 0, name="beside the image")
    game.cast("blink")
    game.tick()
    near("blink: 10 blocks further where the player looks, through an enemy", game.player.pos, (0.5, 64.0, 10.5))
    images = things(game, "weapons.image")
    check("blink: an image of the player stays where they were", [(e.type, e.pos, str(e.nbt.getCompoundOrEmpty("profile"))) for e in images],
          [("minecraft:mannequin", (0.5, 64.0, 0.5), f"{{id:[I;{game.player.number},0,0,0]}}")])
    game.tick(count=12)
    check("blink: the enemies around turn on the image", sorted((name, by) for _, name, by in taunts(game)), [("beside the image", "mannequin"), ("in the way", "mannequin")])
    game.tick(count=n["BLINK_TICKS"])
    check("blink: the image is gone after 3 s", (things(game, "weapons.image"), game.markers()), ([], []))
    game = play("focus", "blink")
    for height in (64, 65, 66):
        game.world.solid.add((0, height, 5))
    game.cast("blink")
    game.tick()
    near("blink: it stops before a wall", game.player.pos, (0.5, 64.0, 4.5))
    # the way would move the player less than a block: nothing happens, the cost comes back
    game = play("focus", "blink")
    for height in (64, 65, 66):
        game.world.solid.add((0, height, 1))
    game.cast("blink")
    game.tick()
    check("blink: a wall at the player's face: nothing happens, the mana is back",
          (game.player.pos, game.score("weapons.mana") - game.score("weapons.mana_max") * 1000, things(game, "weapons.image")), ((0.5, 64.0, 0.5), 0, []))
    # aimed 30 degrees up in the open: the player lands up there, as far as the look goes
    game = play("focus", "blink")
    game.player.rot = (0.0, -30.0)
    game.cast("blink")
    game.tick()
    near("blink: aimed 30 degrees up in the open, the player lands up there",
         game.player.pos, (0.5, 64.0 + 10 * math.sin(math.radians(30)), 0.5 + 10 * math.cos(math.radians(30))))
    # aimed at the top of a wall four blocks high: the player lands before the wall
    game = play("focus", "blink")
    for wall_top_y in (64, 65, 66, 67):
        for wall_top_x in range(-2, 3):
            game.world.solid.add((wall_top_x, wall_top_y, 5))
    game.player.rot = (0.0, -23.0)  # at the top block of the wall
    game.cast("blink")
    game.tick()
    check("blink: aimed at the top of a wall four blocks high, the player lands before it",
          (3.0 < game.player.pos[2] < 5.0, game.player.pos[1] < 68.0), (True, True))
    # level on stepped ground rising one block: the way climbs the step
    game = play("focus", "blink")
    for step_up_x in range(-2, 3):
        for step_up_z in range(4, 13):
            game.world.solid.add((step_up_x, 64, step_up_z))
    game.cast("blink")
    game.tick()
    check("blink: level on stepped ground rising one block, the way climbs it",
          (game.player.pos[1] >= 65.0, 8.0 < game.player.pos[2] < 12.0), (True, True))
    # a diagonal wall of full blocks, three high, aimed at square-on: the same sweep as the
    # step behind an enemy: Blink never ends behind it
    slipped = []
    for sweep in range(29):
        along = 0.05 * sweep * math.sqrt(0.5)
        game = play("focus", "blink")
        for cell in range(-6, 13):
            for wall_y in (64, 65, 66):
                game.world.solid.add((cell, wall_y, cell))
        game.player.pos = (4.5 + along, 64.0, 0.5 + along)
        game.player.rot = (45.0, 0.0)
        game.cast("blink")
        game.tick()
        if game.player.pos[0] - game.player.pos[2] < 0.0:
            slipped.append(round(0.05 * sweep, 2))
    check("blink: a diagonal wall of full blocks is never ended up behind, wherever the line meets it", slipped, [])

    # --- Arcane Orb: flies 20 blocks, pulls the enemies within 4 blocks, hits them twice a second for 40%
    game = play("focus", "arcane_orb")
    pulled = game.mob(2, 8, name="near its path")
    game.mob(6, 8, name="away from it")
    game.cast("arcane_orb")
    loosed = 1 + EVENTS["focus_orb"][0]
    game.tick(count=loosed + n["ORB_TICKS"] + 12)
    wanted = []
    for age in range(n["ORB_EVERY"], n["ORB_TICKS"] + 1, n["ORB_EVERY"]):  # where the orb is at each pulse
        orb = (0.5, 65.62, 0.5 + 1.0 + n["ORB_SPEED"] * age)
        if math.dist(orb, pulled.pos) <= n["ORB_REACH"]:
            wanted.append((loosed + age, "near its path", b * 400 // 1000))
    check(f"arcane orb: 40% twice a second to the enemies within 4 blocks of it ({len(wanted)} times as it passes)", named(game.hits()), wanted)
    check("arcane orb: it drags them to itself", sign(Game.motion(pulled)[0]), 1)
    check("arcane orb: gone after 20 blocks", (things(game, "weapons.thing"), effects(game)), ([], []))
    game = play("focus", "arcane_orb")
    for height in (64, 65, 66):
        game.world.solid.add((0, height, 6))
    game.cast("arcane_orb")
    game.tick(count=loosed + 30)
    check("arcane orb: a wall stops it", things(game, "weapons.thing"), [])

    # --- Smite: the enemy you look at within 20 blocks: 160%, and the ally nearest to it heals 5% of max health
    game = play("focus", "smite")
    game.mob(0, 12, name="smitten"), game.mob(1.5, 12, name="next to it")
    close, further = game.ally(1, 11, max_hp=1000, hp=500), game.ally(0, 6, max_hp=1000, hp=500)
    game.cast("smite")
    at = 1 + EVENTS["focus_smite"][0]
    game.tick(count=at)
    check("smite: 160% to the enemy looked at, and to it alone", named(game.hits()), [(at, "smitten", b * 1600 // 1000)])
    check("smite: the ally nearest to it heals 5% of their max health", (game.score("weapons.hp", close), game.score("weapons.hp", further)), (550, 500))
    game = play("focus", "smite")
    game.mob(0, 23, name="too far")
    game.cast("smite")
    game.tick(count=at + 2)
    check("smite: nothing beyond 20 blocks", (game.hits(), game.markers()), ([], []))

    # --- Sanctuary: 5 blocks wide for 8 s: allies heal 3% of max health each second, enemy projectiles cannot enter
    game = play("focus", "sanctuary")
    inside, outside = game.ally(1, 1, max_hp=1000, hp=500), game.ally(0, 4, max_hp=1000, hp=500)
    pet = Entity("wolf", (game.player.pos[0] - 1, game.player.pos[1], game.player.pos[2] - 1), health=20.0)
    pet.health = 10.0
    pet.tags.add("weapons.companion")
    game.world.entities.append(pet)
    shooter = game.mob(0, 12, name="shooter")
    game.cast("sanctuary")
    blessed = 1 + EVENTS["focus_sanctuary"][0]
    game.tick(count=blessed + 5)
    theirs, ours = Entity("arrow", (0.5, 65.0, 2.5)), Entity("arrow", (1.5, 65.0, 1.5))
    theirs.origin, ours.origin = shooter, game.player
    game.world.entities += [theirs, ours]
    game.tick()
    check("sanctuary: an arrow an enemy shot does not enter it, one a player shot does", (theirs.removed, ours.removed), (True, False))
    dome = [e for e in effects(game) if model_of(e) == "weapons:thing/dome_gold"]
    check("sanctuary: the dome of light rides the sanctuary", [e.vehicle in things(game, "weapons.thing") for e in dome], [True])
    # the shell stands on the ground of the circle (the display only carries the model up
    # by half its height) and grows to DOME_SIZE times its size
    full = dome[0].nbt.getCompoundOrEmpty("item").getCompoundOrEmpty("components").getCompoundOrEmpty("minecraft:custom_data").getCompoundOrEmpty("grow").getCompoundOrEmpty("transformation")
    scale = float(full.getListOrEmpty("scale").getFloatOr(1, 0.0))
    check("sanctuary: the dome is shown DOME_SIZE times its size", scale, n["DOME_SIZE"])
    near("sanctuary: the dome stands on the ground, not over the heads", (float(full.getListOrEmpty("translation").getFloatOr(1, 0.0)),), (scale / 2,))
    # as wide as the circle: the width of the model in units (the panels of the shell are
    # turned: each corner goes through its element's rotation, x then y then z, as the game
    # turns it), over 16, times its scale
    xs = []
    for element in json.loads((ROOT / "art/models/dome/model.json").read_text(encoding="utf-8"))["elements"]:
        rot = element.get("rotation", {})
        degrees = {rot["axis"]: rot["angle"]} if "axis" in rot else rot
        for cx in (element["from"][0], element["to"][0]):
            for cy in (element["from"][1], element["to"][1]):
                for cz in (element["from"][2], element["to"][2]):
                    point = [cx, cy, cz]
                    if rot:
                        point = [p - o for p, o in zip(point, rot["origin"])]
                        for axis, pair in (("x", (1, 2)), ("y", (2, 0)), ("z", (0, 1))):
                            angle = math.radians(degrees.get(axis, 0.0))
                            point[pair[0]], point[pair[1]] = (point[pair[0]] * math.cos(angle) - point[pair[1]] * math.sin(angle),
                                                              point[pair[0]] * math.sin(angle) + point[pair[1]] * math.cos(angle))
                        point = [p + o for p, o in zip(point, rot["origin"])]
                    xs.append(point[0])
    check("sanctuary: the dome is as wide as the circle, within a quarter of a block",
          abs((max(xs) - min(xs)) / 16 * n["DOME_SIZE"] - 2 * n["SANCTUARY_REACH"]) <= 0.25, True)
    # a stopped projectile leaves a golden arrow of light stuck where it stopped, for a while
    stuck = [e for e in effects(game) if model_of(e) == "weapons:thing/arrow_gold"]
    check("sanctuary: a stopped projectile leaves a golden arrow of light where it stopped",
          [e.pos for e in stuck], [theirs.pos])
    # golden specks (particles) drift in the dome every tick while it stands
    specked = game.world.tick
    game.tick(count=20)
    specks = {tick for tick, what, _, where in game.world.log
              if what == "particle" and tick > specked and where[1] > game.player.pos[1] + 1.5}
    check("sanctuary: golden specks drift in the dome every tick", len(specks), 20)
    game.tick(count=n["ARROW_STUCK"])
    check("sanctuary: the stuck arrow fades after a few seconds", [e for e in effects(game) if model_of(e) == "weapons:thing/arrow_gold"], [])
    game.tick(count=n["SANCTUARY_TICKS"])
    check("sanctuary: an ally in it heals 3% of their max health each second for 8 s, one outside nothing", (game.score("weapons.hp", inside), game.score("weapons.hp", outside)), (500 + 8 * 30, 500))
    check("sanctuary: a pet, summon or image in it is an ally too: 3% of its max health each second", round(pet.health, 2), 14.8)
    check("sanctuary: gone after 8 s", (things(game, "weapons.thing"), [e for e in effects(game) if "weapons.thing" in e.tags]), ([], []))
    game.tick()
    check("sanctuary: and its dome with it", [e for e in effects(game) if model_of(e) == "weapons:thing/dome_gold"], [])

    # --- Divine Ire: the light gathers up to 3 s, then a beam 25 blocks long: up to 450%; the
    # allies in it are healed instead. Left alone it gathers to the end; its key pressed again lets it go
    for pressed in (None, 30, CHANNEL_DEBOUNCE + 1):
        game = play("focus", "divine_ire")
        game.mob(0, 5, name="at 5"), game.mob(0, 20, name="at 20"), game.mob(0, 27, name="at 27"), game.mob(3, 10, name="beside")
        friend = game.ally(0, 10, max_hp=1000, hp=500)
        game.cast("divine_ire")
        gathered = n["IRE_LIMIT"]
        if pressed:
            game.tick(count=pressed)
            gathered = let_go(game, "divine_ire")
        game.tick(count=n["IRE_LIMIT"] + 40)
        factor = max(gathered * n["IRE_FACTOR"] // n["IRE_LIMIT"], n["IRE_LEAST"])
        at = gathered + EVENTS["focus_ire"][0]
        check(f"divine ire gathered {gathered} ticks: {factor / 10:g}% to the enemies on 25 blocks", sorted(named(game.hits())), sorted((at, name, b * factor // 1000) for name in ("at 5", "at 20")))
        check("divine ire: an ally in the beam is healed, by the time it was held", game.score("weapons.hp", friend) - 500, n["IRE_HEAL"] * 20 * gathered // n["IRE_LIMIT"] * 1000 // 2000)
        check("divine ire: nothing is left of it", (effects(game), game.score("weapons.channel")), ([], 0))


# =============================================================== effects of the attacks a count brings
def models(game, first=0, last=10 ** 9, hits=False):
    """The effects shown from a tick to another: the sprite, palette and kind of each. Without
    `hits`, not the grey hit effect every plain attack shows on what it hits (hit_effects).
    Cracks are drawn three ways and shown one by chance (weapons:vfx cracks()): each is named
    `crack` here."""
    found = []
    for tick, what, entity, _ in game.world.log:
        if what == "summon" and first <= tick <= last and "weapons.vfx" in entity.tags:
            model = str(entity.nbt.getCompoundOrEmpty("item").getCompoundOrEmpty("components").getStringOr("minecraft:item_model", ""))
            model = re.sub(r"^crack_[bc]_", "crack_", model.removeprefix("weapons:vfx/"))
            if hits or "_grey_" not in model:
                found.append(model)
    return sorted(found)


def models_seen(game):
    """The item model of every item display made so far, as it is now (or was when it went)."""
    return {model_of(entity) for _, what, entity, _ in game.world.log if what == "summon" and entity.type == "minecraft:item_display"}


# (category, ability or ultimate): the 3D models it must show (art/models), each with the
# palette that colours it when it is drawn in greys
MODELS_SHOWN = {
    ("gladius", "judgment"): {"weapons:thing/hammer_gold"},
    ("gladius", "divine_storm"): {"weapons:thing/sky_beam_gold"},
    ("gladius", "avenging_wrath"): {"weapons:thing/sky_beam_gold"},
    ("hasta", "spearfield"): {"weapons:thing/spear_tips_nature"},
    ("hasta", "reap"): {"weapons:thing/scythe_shadow"},
    ("hasta", "death_grip"): {"weapons:thing/chain_shadow"},
    ("hasta", "soul_rend"): {"weapons:thing/soul_skull_shadow"},
    ("hasta", "storm_lance"): {"weapons:thing/lightning_water"},
    ("hasta", "skewer"): {"weapons:thing/spear_nature"},
    ("hasta", "tidal_wave"): {"weapons:thing/sea_water", "weapons:thing/wave_water"},
    ("telum", "piercing_shot"): {"weapons:thing/arrow_gold"},
    ("telum", "barrage"): {"weapons:thing/arrow_gold"},
    ("telum", "snipe"): {"weapons:thing/arrow_gold"},
    ("telum", "hawk_strike"): {"weapons:thing/hawk"},
    ("telum", "explosive_arrow"): {"weapons:thing/arrow_bomb"},
    ("telum", "ballista"): {"weapons:thing/ballista", "weapons:thing/ballista_bolt"},
    ("telum", "stampede"): {"weapons:thing/beast_nature"},
    ("telum", "blast_rain"): {"weapons:thing/sky_beam_fire", "weapons:thing/arrow_bomb"},
    ("focus", "flame_wall"): {"weapons:thing/fire_fire"},
    ("focus", "arcane_orb"): {"weapons:thing/black_hole"},
    ("focus", "smite"): {"weapons:thing/sky_beam_gold"},
    ("focus", "sanctuary"): {"weapons:thing/dome_gold", "weapons:thing/sky_beam_gold"},
    ("focus", "divine_hymn"): {"weapons:thing/sky_beam_gold"},
}


def models_3d():
    """The abilities and ultimates that show 3D models show them: cast with enemies around."""
    for (category, key), wanted in MODELS_SHOWN.items():
        game = play(category, key)
        for right, ahead in ((0, 3), (2, 5), (-2, 6), (0, 9)):
            game.mob(right, ahead)
        game.cast(key, test=True)
        game.tick(count=120)
        check(f"3D models: {category} {key} shows {', '.join(sorted(name.removeprefix('weapons:thing/') for name in wanted))}", sorted(wanted - models_seen(game)), [])


def hit_effects():
    """A plain attack shows a grey spark on each enemy it hits (a grey cross for a critical
    hit), a melee one and a shot alike; an ability shows only its own effects."""
    game, at, cd = attacks("test_gladius", [], 1)
    check("hit effect: a sweep shows a grey spark on the enemy it hits", models(game, hits=True), ["spark_grey_board"])
    game, at, cd = attacks("false_orb_of_dominance", [], 1, enemy=(0, 6))
    check("hit effect: a bolt shows a grey spark on the enemy it hits", models(game, hits=True).count("spark_grey_board"), 1)
    game = Game("test_acies")
    game.world.set_score(game.player, "weapons.id.criticalRate", 50)
    game.mob(0, 2, name="enemy")
    for _ in range(12):
        swing(game)
    plain = PLAIN["acies"]
    crits = sum(1 for _, _, amount in game.hits() if amount > plain)
    shown_hits = models(game, hits=True)
    check("hit effect: a grey cross for each critical hit, a grey spark for each other one",
          (shown_hits.count("cross_grey_board"), shown_hits.count("spark_grey_board"), 0 < crits < 12), (crits, len(game.hits()) - crits, True))
    game = play("acies", "puncture")
    game.mob(0, 2, name="front")
    game.cast("puncture")
    game.tick(count=12)
    check("hit effect: an ability does not show it", [model for model in models(game, hits=True) if "_grey_" in model], [])


def cooldown(game):
    return cooldown_ticks()[game.score("weapons.speed_tier")]


def attacks(weapon, nodes, count, enemy=(0, 2)):
    """A game where the attack button is held for `count` attacks in a row at an enemy; returns
    it with the tick each attack started on."""
    game = Game(weapon, nodes=nodes)
    game.mob(*enemy, name="enemy")
    cd = cooldown(game)
    game.tick(hold=True, count=(count - 1) * cd + 1)
    game.tick(count=cd - 1)
    return game, [1 + attack * cd for attack in range(count)], cd


def movesets():
    # --- Acies
    game, at, cd = attacks("test_acies", ["twin_fangs"], 3)
    check("twin fangs: the third stab shows its two needles and a cross on the enemy, the plain stabs nothing", (models(game, 1, at[2] - 1), models(game, at[2])),
          ([], ["cross_blood_board", "thrust_blood_beam", "thrust_blood_beam"]))
    game, at, cd = attacks("test_acies", ["finishing_flourish"], 4)
    check("finishing flourish: a spark over the enemy after the third stab in a row, then the slash is seen", (models(game, 1, at[3] - 1), models(game, at[3])),
          (["spark_gold_board"], ["burst_gold_board", "slash_gold_ground"]))
    game, at, cd = attacks("test_acies", ["vanishing_strike"], 4)
    check("vanishing strike: a spark over the enemy after the third stab, then smoke where the player leaves and arrives", (models(game, 1, at[3] - 1), models(game, at[3])),
          (["spark_shadow_board"], ["puff_shadow_board", "puff_shadow_board"]))
    game, at, cd = attacks("test_acies", [], 4)
    check("acies without those nodes: no effect", models(game), [])

    # --- Gladius
    game, at, cd = attacks("test_gladius", ["third_stroke"], 3)
    check("third stroke: the thrust of every third sweep is seen", (models(game, 1, at[2] - 1), models(game, at[2])), ([], ["thrust_fire_beam"]))
    game, at, cd = attacks("test_gladius", ["crusader_strike"], 4)
    check("crusader strike: the blow of every fourth sweep is a cut of light from above, with the heal", (models(game, 1, at[3] - 1), models(game, at[3])),
          ([], ["heal_gold_board", "slash_gold_ground", "weapons:thing/sky_beam_gold"]))
    game, at, cd = attacks("test_gladius", ["flowing_blade"], 3, enemy=(0, 6))
    check("flowing blade: the spin of every third sweep is seen", (models(game, 1, at[2] - 1), models(game, at[2])), ([], ["spin_wind_ground"]))
    game = Game("test_gladius", nodes=["guard_stance"])
    front = game.mob(0, 2, name="front")
    game.world.set_score(game.player, "weapons.hp", 100000)
    game.player.sneaking = True
    game.tick(hold=True, count=5)
    shields = []
    for _ in range(4):
        game.hurt(front)
        shields.append(len(things(game, "weapons.guard")))
        game.tick(hold=True)
    check("guard stance: a small shield over the player for each hit blocked, three at most", shields, [1, 2, 3, 3])
    game.player.sneaking = False
    start = game.world.tick + 1
    game.tick(hold=True, count=6)
    check("guard stance: the sweep that uses them takes them away, with a flash", (len(things(game, "weapons.guard")), "burst_gold_board" in models(game, start)), (0, True))

    # --- Gravis
    game, at, cd = attacks("test_gravis", ["overhead_smash"], 3)
    check("overhead smash: every third swing shows a cut from above and the ground cracked", (models(game, 1, at[2] - 1), models(game, at[2])),
          ([], ["burst_earth_board", "crack_earth_ground", "slash_earth_ground"]))

    # --- Hasta
    game, at, cd = attacks("test_hasta", ["harvest"], 4)
    check("harvest: every fourth attack shows a dark hook, and claw marks on the enemy it pulls", (models(game, 1, at[3] - 1), models(game, at[3])),
          ([], ["claw_shadow_board", "slash_shadow_ground"]))

    # --- Telum
    game, at, cd = attacks("test_telum", ["double_nock"], 3, enemy=(0, 6))
    check("double nock: a cross of light at the bow for each of the two arrows of every third shot", (models(game, 1, at[2] - 1), models(game, at[2])), ([], ["cross_gold_board"] * 2))

    # --- Focus
    game, at, cd = attacks("false_orb_of_dominance", ["flame_fan"], 3, enemy=(0, 6))
    check("flame fan: three flames at the staff on every third bolt", (models(game, 1, at[2] - 1), models(game, at[2])), ([], ["flame_fire_wall"] * 3))
    game, at, cd = attacks("false_orb_of_dominance", ["halo"], 5, enemy=(0, 6))
    check("halo: a circle at the staff on every fifth bolt, and a ring of light where it lands", (models(game, 1, at[4] - 1), models(game, at[4])),
          ([], ["burst_gold_board", "circle_gold_wall", "ring_gold_ground"]))
    game, at, cd = attacks("false_orb_of_dominance", ["arcane_barrage"], 2, enemy=(0, 6))
    check("arcane barrage: an orb over the player for each charge", (game.score("weapons.barrage"), len(things(game, "weapons.barrage"))), (2, 2))
    game.player.sneaking = True
    game.tick(hold=True)
    game.tick(count=10)
    check("arcane barrage: fired, the orbs are gone", (game.score("weapons.barrage"), len(things(game, "weapons.barrage"))), (0, 0))

# =============================================================== the weight of the blows
STONE = "minecraft:stone"
QUARTERS = (0, 90, 180, -90)  # the turns of a heap, as module weapons:impact has them


def lay(game, reach=9, deep=3):
    """Ground that heaves (stone) under the floor, `reach` blocks around where the player
    starts: the floor of the model itself is bedrock, which is no ground for the blows."""
    for x in range(-reach, reach + 1):
        for z in range(-reach, reach + 1):
            for y in range(64 - deep, 64):
                game.world.blocks[(x, y, z)] = STONE


def pose(tag):
    """(translation, left_rotation, scale) of a transformation of a display."""
    def floats(name):
        values = tag.getListOrEmpty(name)
        return tuple(round(float(values.getFloatOr(index, 0.0)), 4) for index in range(values.size()))
    return floats("translation"), floats("left_rotation"), floats("scale")


def pose_right(entity):
    """The right_rotation of the transformation of a display: the turn it is drawn with
    before the rest of the pose."""
    values = entity.nbt.getCompoundOrEmpty("transformation").getListOrEmpty("right_rotation")
    return tuple(round(float(values.getFloatOr(index, 0.0)), 4) for index in range(values.size()))


def remembered(entity, name="to"):
    """What a display of the heaved ground remembers under a name (the custom data of its
    item): the pose it goes to, and in how many ticks."""
    data = entity.nbt.getCompoundOrEmpty("item").getCompoundOrEmpty("components").getCompoundOrEmpty("minecraft:custom_data").getCompoundOrEmpty(name)
    return pose(data.getCompoundOrEmpty("transformation")), int(data.getIntOr("interpolation_duration", -1))


def held(entity):
    """The item an item display holds."""
    return str(entity.nbt.getCompoundOrEmpty("item").getStringOr("id", ""))


def raised(game):
    """The copies of blocks of the ground the blows raised: {the block each stands in for
    (it is on the top of it): the display}."""
    return {(math.floor(e.pos[0]), round(e.pos[1]) - 1, math.floor(e.pos[2])): e for e in game.world.entities if "weapons.raised" in e.tags}


def chipped(game):
    """The cracks the blows drew on blocks: {the block they are drawn on: the display}. The
    display is in a free block next to its block; its translation, the way it is turned (x
    its left, z ahead), puts the cracks on the block."""
    found = {}
    for e in game.world.entities:
        if "weapons.chip" in e.tags:
            place = pose(e.nbt.getCompoundOrEmpty("transformation"))[0]
            yaw = math.radians(e.rot[0])
            drawn = (e.pos[0] + place[0] * math.cos(yaw) - place[2] * math.sin(yaw), e.pos[1] + place[1], e.pos[2] + place[0] * math.sin(yaw) + place[2] * math.cos(yaw))
            found[tuple(math.floor(value) for value in drawn)] = e
    return found


def pieces(game):
    return [e for e in game.world.entities if "weapons.rubble" in e.tags]


def turned_columns(columns, quarter):
    """Where the columns of a heap are in the world once the heap is turned (a column is
    `x` blocks to the left and `z` ahead): {(x, z): column}."""
    yaw = math.radians(QUARTERS[quarter])
    return {(round(c.x * math.cos(yaw) - c.z * math.sin(yaw)), round(c.x * math.sin(yaw) + c.z * math.cos(yaw))): c for c in columns}


def heap_of(found, columns_of, spared=()):
    """Which heap a blow took and how it turned it: the (heap, quarter) whose columns that
    rise, without the `spared` ones, are the blocks `found` ((x, z) from the blow); None when
    no heap is that."""
    for heap in range(VARIANTS):
        for quarter in range(4):
            if {place for place, column in turned_columns(columns_of(heap), quarter).items() if column.lift} - set(spared) == set(found):
                return heap, quarter
    return None


def blow_function(crater=0, hollow=0, trench=0):
    """A blow in use that heaves that crater and that trench: (its function
    weapons:impact/hit/<n>, its power), read from what the build wrote."""
    folder = ROOT / "data" / "weapons" / "function" / "impact"
    for file in sorted((folder / "hit").glob("*.mcfunction"), key=lambda file: int(file.stem)):
        ground = re.search(r"function weapons:impact/ground/(\d+)", file.read_text(encoding="utf-8"))
        if not ground:
            continue
        heave = (folder / "heave" / f"{ground.group(1)}.mcfunction").read_text(encoding="utf-8")
        pit = re.search(r"weapons:impact/crater/(\d+)_(\d+)/", heave)
        ditch = re.search(r"weapons:impact/trench/(\d+)/", heave)
        if ((int(pit.group(1)), int(pit.group(2))) if pit else (0, 0)) == (crater, hollow) and (int(ditch.group(1)) if ditch else 0) == trench:
            return f"weapons:impact/hit/{file.stem}", int(re.search(r"weapons:impact/rubble/(\d+)", heave).group(1))
    raise AssertionError(f"no blow in use with a crater of {crater} (flat middle {hollow}) and a trench of {trench}")


def blows():
    """What the blows of the abilities do beyond their damage (landryl/impact.py, weapons:impact/*):
    the ground they heave and the blocks they chip without changing a block of the world, the
    pieces they throw up, the views they shake."""
    passable = Game("test_gravis").world.block_tag("weapons:passable")
    check("no block of the ground is free space for the pack", [name for name in GROUND if f"minecraft:{name}" in passable], [])
    check("stone, grass, planks and glass are ground; bedrock, a slab, a chest and farmland are not",
          [name in GROUND for name in ("stone", "grass_block", "oak_planks", "glass", "bedrock", "oak_slab", "chest", "farmland")], [True] * 4 + [False] * 4)
    lean = []
    for radius in (2, 3, 6):
        for heap in range(VARIANTS):
            for c in crater_columns(radius, 0, heap):
                distance = math.hypot(c.x, c.z)
                if c.lift and distance >= 1.5:
                    lean.append(turned(c.turn, (0.5 * c.x / distance, 0.5, 0.5 * c.z / distance))[1] > turned(c.turn, (-0.5 * c.x / distance, 0.5, -0.5 * c.z / distance))[1])
    check("a crater: every block of it leans with its far side up, as if the blow had pushed the middle down", (all(lean), len(lean) > 100), (True, True))
    check("a crater: its heaps are not the same", len({tuple(crater_columns(3, 0, heap)) for heap in range(VARIANTS)}), VARIANTS)

    # --- a crater, at the block under where the player starts: a slam of power 2
    name, power = blow_function(crater=3)
    middle = Context(None, (0.3, 64.0, 0.6), (0.0, 0.0))
    game = Game("test_gravis")
    lay(game)
    move_to(game, 0, 20)
    before = dict(game.world.blocks)
    game.world.run(name, middle)
    up = raised(game)
    heap = heap_of({(x, z) for x, _, z in up}, lambda heap: crater_columns(3, 0, heap))
    check("a crater: the blocks of the ground of one of its heaps rise, turned by a quarter turn or more", (heap is not None, {y for _, y, _ in up}), (True, {63}))
    columns = turned_columns(crater_columns(3, 0, heap[0]), heap[1])
    check("a crater: no block of the world is changed", (game.world.blocks == before, [entry for entry in game.world.log if entry[1] == "block"]), (True, []))
    check("a crater: over each block a copy of it, an item display that holds the block", ({e.type for e in up.values()}, {held(e) for e in up.values()}), ({"minecraft:item_display"}, {STONE}))
    check("a crater: each copy is on the top of its block (lit as the ground is), turned as the heap is",
          ({(e.pos[0] % 1, e.pos[1] % 1, e.pos[2] % 1) for e in up.values()}, {(e.rot[0] % 360, e.rot[1]) for e in up.values()}), ({(0.5, 0.0, 0.5)}, {(float(QUARTERS[heap[1]] % 360), 0.0)}))
    check("a crater: on its first tick a copy is sunk in its block, a little smaller than it, where it is not seen", {pose(e.nbt.getCompoundOrEmpty("transformation")) for e in up.values()},
          {((0.0, round(-0.5 - SUNK, 4), 0.0), (0.0, 0.0, 0.0, 1.0), (SUNK_SIZE,) * 3)})
    wanted = {(x, 63, z): (((0.0, round(c.lift - 0.5, 4), 0.0), tuple(round(value, 4) for value in c.turn), (1.0, 1.0, 1.0)), RISE_TICKS) for (x, z), c in columns.items() if c.lift}
    check("a crater: each copy remembers where it rises to: its top that many blocks over the ground, tilted as its column says", {place: remembered(e) for place, e in up.items()}, wanted)
    game.tick()
    check("on its second tick each copy starts to rise, smoothly", {place: (pose(e.nbt.getCompoundOrEmpty("transformation")), int(e.nbt.getIntOr("interpolation_duration", -1))) for place, e in up.items()}, wanted)
    thrown = pieces(game)
    flights = {(remembered(e), remembered(e, "down")) for e in thrown}
    wanted_flights = [{((piece.top, piece.top_turn, (piece.size,) * 3), RUBBLE_UP) for piece in rubble(power, pick)} for pick in range(VARIANTS)]
    check("a crater: pieces of the struck block fly up, as many as the power of the blow says, each holding the block", (len(thrown), {held(e) for e in thrown}), (RUBBLE[power], {STONE}))
    check("a crater: the pieces are one of the heaps of pieces", {up_to for up_to, _ in flights} in wanted_flights, True)
    check("a crater: each piece goes up, then comes down on the ground farther out, smaller",
          all(top[0][0][1] > 0.8 and down[0][0][1] < 0.2 and math.hypot(down[0][0][0], down[0][0][2]) > math.hypot(top[0][0][0], top[0][0][2]) and down[0][2][0] < top[0][2][0] and down[1] == RUBBLE_DOWN
              for top, down in flights), True)
    game.tick(count=RUBBLE_UP)
    check("a piece at the top of its flight starts to fall", {pose(e.nbt.getCompoundOrEmpty("transformation")) for e in thrown} == {down[0] for _, down in flights}, True)
    game.tick(count=RUBBLE_DOWN)
    check("and is gone where it lands", pieces(game), [])
    game.tick(count=HOLD[power] - 2 - RUBBLE_UP - RUBBLE_DOWN)
    check("the ground stays heaved for the time of the power of the blow", (len(raised(game)), [e for e in up.values() if "weapons.sinking" in e.tags]), (len(up), []))
    sunk = (((0.0, round(-0.5 - SUNK, 4), 0.0), (0.0, 0.0, 0.0, 1.0), (SUNK_SIZE,) * 3), SINK_TICKS)
    game.tick(count=HOLD_SPREAD + 2)
    check("then each copy sinks back into its block, not all on one tick",
          ({(pose(e.nbt.getCompoundOrEmpty("transformation")), int(e.nbt.getIntOr("interpolation_duration", -1))) for e in up.values()},
           len({game.score("weapons.heave.end", e) for e in up.values()}) > 1), ({sunk}, True))
    game.tick(count=SINK_TICKS + 2)
    check("and is gone, the ground as it was", (raised(game), game.world.blocks == before), ({}, True))

    # --- what rises, what is chipped, what is left alone
    game = Game("test_gravis")
    lay(game)
    wall = [(1, 64, 0), (1, 65, 0), (1, 66, 0), (1, 67, 0)]  # four whole blocks on the ground, one on the other
    game.world.blocks.update({place: STONE for place in wall})
    game.world.blocks.update({(-1, 63, 0): "minecraft:grass_block", (-1, 64, 0): "minecraft:short_grass", (0, 63, 1): "minecraft:oak_slab", (0, 64, -1): "minecraft:oak_fence",
                              (0, 63, 2): "minecraft:bedrock", (2, 63, 1): "minecraft:air", (-2, 63, 1): "minecraft:air", (-2, 62, 1): "minecraft:air", (-2, 61, 1): "minecraft:air",
                              (0, 63, -2): "minecraft:air", (0, 62, -2): "minecraft:air", (-1, 64, 2): STONE, (-1, 65, 2): "minecraft:oak_slab"})
    for buried in ((2, 64, -1), (3, 64, -1), (3, 65, -1), (3, 66, -1), (1, 64, -1), (2, 64, -2), (2, 65, -1)):
        game.world.blocks[buried] = STONE  # (2, 64, -1) has a block on each side and one on it; (3, 64, -1) is a pillar of three
    game.world.blocks[(2, 64, 0)] = STONE
    game.ally(-1, 1)
    game.mob(1, -1)
    left = Entity("item_display", (-1.5, 64.0, 0.5))
    left.tags.add("weapons.thing")
    game.world.entities.append(left)
    move_to(game, 0, 20)
    before = dict(game.world.blocks)
    spared = {(1, 0): "a wall of four whole blocks stands on it", (3, -1): "a pillar of three stands on it", (0, -1): "a fence stands on it", (0, 2): "bedrock, not ground",
              (1, 1): "a player stands on it", (-2, 0): "something an ability left lies on it"}
    stepped = {(2, 0): 64, (1, -1): 64, (2, -2): 64, (-1, 2): 65, (2, -1): 65}  # the top of a step of the ground over the level of the blow
    game.world.run(name, Context(None, (0.5, 64.0, 0.5), (0.0, 0.0)))
    up = raised(game)
    lower = {(2, 1), (-2, 1), (0, -2)}  # the top of the ground is lower there
    heap = heap_of({(x, z) for x, _, z in up}, lambda heap: crater_columns(3, 0, heap), spared=set(spared) | {(-2, 1)})
    check("a crater: the blocks of the ground rise, each with free space on it, never under a player or a thing an ability left (an enemy's does), not under a fence, not bedrock, not a wall of three or more",
          heap is not None, True)
    columns = turned_columns(crater_columns(3, 0, heap[0]), heap[1])
    check("the case has columns that rise in every heap where it matters", sorted(place for place in (*spared, *stepped, *lower, (-1, 0), (-1, -1), (0, 1)) if place not in columns), [])
    check("a crater: a block with a small plant on it rises as the grass it is; down a slope the top block rises, one or two blocks lower, not three",
          ((-1, 63, 0) in up and held(up[(-1, 63, 0)]), [place for place in up if (place[0], place[2]) in lower]), ("minecraft:grass_block", sorted([(2, 62, 1), (0, 61, -2)])))
    check(f"a crater: where the ground steps up {HEAVE_UP} blocks at most, the top of the step rises, one or two blocks higher; a slab rises as the slab it is",
          ({(x, z): y for x, y, z in up if (x, z) in stepped}, held(up[(-1, 65, 2)]), held(up[(0, 63, 1)])), (stepped, "minecraft:oak_slab", "minecraft:oak_slab"))
    check("a crater: no block of the world is changed", game.world.blocks == before, True)
    marks = chipped(game)
    stage = columns[(1, 0)].chip
    check("a crater: a wall of whole blocks higher than a step is chipped, the blocks of it up to 3, each lighter; under the top of a step of two the block is chipped when a side of it is free; a slab is not",
          ({place: game.score("weapons.chip", e) for place, e in marks.items() if place[0] == 1 and place[2] == 0}, (-1, 64, 2) in marks, (-1, 65, 2) in marks, (2, 64, -1) in marks),
          ({wall[0]: stage, wall[1]: max(0, stage - CHIP_STEP), wall[2]: max(0, stage - 2 * CHIP_STEP)}, True, False, False))
    check("a crater: the cracks are the look of their weight", {model_of(e) for e in marks.values()}, {CHIP_ITEM})
    check("the cracks of a block show the frame of their weight", {frames_shown(game, e)[-1][1] == game.score("weapons.chip", e) for e in marks.values() if game.score("weapons.chip", e)}, {True})
    check("a crater: the cracks of a block are a display in a free block next to it, just larger than the block",
          ({game.world.passable(e.pos) for e in marks.values()}, {pose(e.nbt.getCompoundOrEmpty("transformation"))[2] for e in marks.values()}), ({True}, {(CHIP_SIZE,) * 3}))
    check("a crater: over the block when that is free, else at a free side of it, turned to it; a block with no free side gets none",
          (marks[(3, 66, -1)].pos, marks[wall[0]].pos, marks[wall[0]].rot[0] % 360, marks[wall[2]].pos, marks[wall[2]].rot[0] % 360, (2, 64, -1) in marks),
          ((3.5, 67.0, -0.5), (1.5, 64.5, 1.25), 180.0, (1.5, 66.5, -0.25), 0.0, False))
    # --- a second blow there, a second later: the copies and the cracks that are there are used again
    game.tick(count=20)
    game.world.run(name, Context(None, (0.5, 64.0, 0.5), (0.0, 0.0)))
    copies = [e for e in game.world.entities if "weapons.raised" in e.tags]
    cracks = [e for e in game.world.entities if "weapons.chip" in e.tags]
    check("a second blow on heaved ground: no block gets a second copy, no block a second set of cracks", (len(copies), len(cracks)), (len(raised(game)), len(marks)))
    struck = [e for e in up.values() if game.score("weapons.heave", e) == 0]
    check("a second blow: the copies it strikes jolt again from where they are and stay as long again, the others go on",
          (len(struck) > 0, {game.score("weapons.heave", e) for e in up.values()} <= {0, 20}, all(HOLD[power] <= game.score("weapons.heave.end", e) <= HOLD[power] + HOLD_SPREAD for e in struck)),
          (True, True, True))
    check("a second blow: the cracks of a block last again, and are no lighter", ({game.score("weapons.heave", e) for e in cracks}, game.score("weapons.chip", marks[wall[0]]) >= stage), ({0}, True))
    # --- a block that is no longer there (somebody mined it): its copy, its cracks go at once
    heaved = len(raised(game))
    mined = list(raised(game))[:2]
    for place in (*mined, wall[0], (3, 64, -1)):
        game.world.blocks[place] = "minecraft:air"
    game.tick()
    check("a block of the heaved ground that is mined: its copy goes at once, the others stay", ([place in raised(game) for place in mined], len(raised(game))), ([False, False], heaved - 2))
    check("a chipped block that is mined: its cracks go at once (drawn from over it, or from a side of it), the others stay",
          (wall[0] in chipped(game), (3, 64, -1) in chipped(game), wall[1] in chipped(game)), (False, False, True))

    # --- blocks that are not whole: each copy drawn as its block stands (the same blow on the
    # same seed takes the same heap: its first columns get such a block)
    shapes = ["minecraft:oak_slab[type=top]", "minecraft:oak_slab[type=double]", "minecraft:oak_stairs[facing=north]", "minecraft:oak_stairs[facing=east,half=top]",
              "minecraft:dirt_path", "minecraft:white_carpet"]
    game = Game("test_gravis")
    lay(game)
    move_to(game, 0, 20)
    game.world.run(name, Context(None, (0.5, 64.0, 0.5), (0.0, 0.0)))
    risen = sorted(raised(game))[:len(shapes)]
    game = Game("test_gravis")
    lay(game)
    move_to(game, 0, 20)
    for (x, y, z), block in zip(risen, shapes):
        if "carpet" in block:
            game.world.blocks[(x, y + 1, z)] = block  # a carpet lies on the ground: a step of it, its top rises
        else:
            game.world.blocks[(x, y, z)] = block
    game.world.run(name, Context(None, (0.5, 64.0, 0.5), (0.0, 0.0)))
    copies = {}
    for e in game.world.entities:
        if "weapons.raised" in e.tags:
            copies.setdefault((math.floor(e.pos[0]), math.floor(e.pos[2])), []).append(e)
    found = {}
    for (x, _, z), block in zip(risen, shapes):
        here = copies.get((x, z), [])
        found[block] = ({held(e) for e in here}, len(here), sorted("weapons.flipped" in e.tags for e in here), sorted(e.rot[0] % 360 for e in here))
    turns = {block: found[block][3] for block in shapes}
    check("a crater: a slab, a double slab, stairs, a path and a carpet rise each as what mining it gives; a top slab and stairs at the top upside down, a double slab as two halves, stairs turned the way they face",
          found, {"minecraft:oak_slab[type=top]": ({"minecraft:oak_slab"}, 1, [True], turns["minecraft:oak_slab[type=top]"]),
                  "minecraft:oak_slab[type=double]": ({"minecraft:oak_slab"}, 2, [False, True], turns["minecraft:oak_slab[type=double]"]),
                  "minecraft:oak_stairs[facing=north]": ({"minecraft:oak_stairs"}, 1, [False], [float(STAIRS_YAW["north"] % 360)]),
                  "minecraft:oak_stairs[facing=east,half=top]": ({"minecraft:oak_stairs"}, 1, [True], [float(STAIRS_YAW["east"] % 360)]),
                  "minecraft:dirt_path": ({"minecraft:dirt"}, 1, [False], turns["minecraft:dirt_path"]),
                  "minecraft:white_carpet": ({"minecraft:white_carpet"}, 1, [False], turns["minecraft:white_carpet"])})
    flipped = [e for e in game.world.entities if "weapons.flipped" in e.tags]
    game.tick(count=2)
    check("a copy upside down stays upside down when it rises: turned half a turn about its own x", (len(flipped), {pose_right(e) for e in flipped}), (3, {(1.0, 0.0, 0.0, 0.0)}))

    # --- where the ground is: a blow in the air, a blow inside a block
    for label, place, level in (("a blow two blocks over the ground heaves the ground under it", (0.5, 66.0, 0.5), 63), ("a blow four blocks over the ground leaves it alone", (0.5, 68.0, 0.5), None),
                                ("a blow inside a block (a projectile that stopped in it) strikes that block", (0.5, 63.4, 0.5), 63)):
        game = Game("test_gravis")
        lay(game)
        move_to(game, 0, 20)
        game.world.run(name, Context(None, place, (0.0, 0.0)))
        check(label, {y for _, y, _ in raised(game)}, {level} if level is not None else set())
    game = Game("test_gravis")
    move_to(game, 0, 20)
    game.world.run(name, Context(None, (0.5, 64.0, 0.5), (0.0, 0.0)))
    check("a blow on what is no ground (the floor of the model is bedrock): nothing rises, nothing flies", (raised(game), pieces(game)), ({}, []))
    taken = set()
    for seed in range(1, 13):
        game = Game("test_gravis", seed=seed)
        lay(game)
        move_to(game, 0, 20)
        game.world.run(name, Context(None, (0.5, 64.0, 0.5), (0.0, 0.0)))
        taken.add(heap_of({(x, z) for x, _, z in raised(game)}, lambda heap: crater_columns(3, 0, heap)))
    check("the same blow does not heave the same heap every time: several heaps, several turns", (None in taken, len({heap for heap, _ in taken}) > 1, len({quarter for _, quarter in taken}) > 1), (False, True, True))

    # --- the swing of a Gravis: the ground heaves where its head comes down, not under the player
    game = Game("test_gravis")
    lay(game)
    game.tick(hold=True)
    for _ in range(40):
        if raised(game):
            break
        game.tick()
    check("the swing of a Gravis heaves the ground where its head comes down, 2 blocks ahead of the player",
          heap_of({(x, z - 2) for x, _, z in raised(game)}, lambda heap: crater_columns(CRATER["slam"][1], 0, heap)) is not None, True)

    # --- cracks are drawn three ways, and turned
    drawn = set()
    for seed in range(1, 25):
        game = Game(WEAPON["gravis"], nodes=["fissure"], seed=seed)
        game.cast("fissure")
        game.tick(count=1 + EVENTS["gravis_fissure"][0])
        drawn |= {(model_of(e).removeprefix("weapons:vfx/").split("_earth")[0], e.rot[0] % 360) for e, _ in effects_made(game) if model_of(e).startswith("weapons:vfx/crack")}
    check("the cracks an ability draws on the ground are not always the same: three drawings, each turned by a quarter turn or more by chance",
          ({name for name, _ in drawn}, {turn for _, turn in drawn}), ({"crack", "crack_b", "crack_c"}, {0.0, 90.0, 180.0, 270.0}))

    # --- Fissure: the ground is thrown up along its 10 blocks
    game = play("gravis", "fissure")
    lay(game, reach=12)
    game.cast("fissure")
    game.tick(count=1 + EVENTS["gravis_fissure"][0])
    furrow = {(x, z) for x, _, z in raised(game)}
    check("fissure: the ground is thrown up along its 10 blocks, in one of the heaps of a trench",
          furrow in [{(c.x, c.z) for c in trench_columns(10, heap)} for heap in range(VARIANTS)], True)

    # --- the blocks an older version of the pack broke are put back
    game = Game("test_gravis")
    lay(game)
    game.world.blocks.update({(2, 63, 2): "minecraft:barrier", (3, 63, 3): "minecraft:barrier", (3, 64, 3): "minecraft:air", (4, 63, 4): "minecraft:cobblestone"})
    for place, number in (((3, 64, 3), LEGACY_BROKEN.index("short_grass") + 1), ((2, 63, 2), LEGACY_BROKEN.index("stone") + 1), ((3, 63, 3), LEGACY_BROKEN.index("grass_block") + 1),
                          ((4, 63, 4), LEGACY_BROKEN.index("stone") + 1)):
        record = Entity("marker", (place[0] + 0.5, float(place[1]), place[2] + 0.5))
        record.tags.add("weapons.broken")
        game.world.entities.append(record)
        game.world.set_score(record, "weapons.broken", number)
    game.tick()
    check("a block an older version of the pack broke is put back, the ground before the plant on it; what took its place meanwhile stays; no record is left",
          ([game.world.block(place) for place in ((2, 63, 2), (3, 63, 3), (3, 64, 3), (4, 63, 4))], things(game, "weapons.broken"),
           [data[0] for _, what, _, data in game.world.log if what == "block"].index((3, 63, 3)) < [data[0] for _, what, _, data in game.world.log if what == "block"].index((3, 64, 3))),
          ([STONE, "minecraft:grass_block", "minecraft:short_grass", "minecraft:cobblestone"], [], True))

    # --- the shake of the view (Berserk: an ultimate)
    reach, path = SHAKE_REACH[3], shake_path(SHAKE[3])
    rings = [(reach * end, round(SHAKE[3] * share)) for end, share in SHAKE_RINGS]
    game = ultimate_game("gravis", "berserk")
    game.cast("berserk")
    game.tick(count=EVENTS["gravis_berserk"][0] if EVENTS["gravis_berserk"] else 0)
    check("no shake before the blow", (game.player.rot, game.score("weapons.shake") or 0), ((0.0, 0.0), 0))
    seen = []
    for _ in path:
        game.tick()
        seen.append(game.player.rot)
    near("a blow shakes the view of who is near: every tick a turn, less and less", [value for rot in seen for value in rot], [value / 100 for place in path for value in place], 1e-9)
    check("the first turns are the widest, and the shake is over", (max(abs(value) for value in seen[0]) > max(abs(value) for value in seen[-2]), game.score("weapons.shake")), (True, 0))
    near("the view is left where the player holds it", game.player.rot, (0.0, 0.0), 1e-9)
    first = [shake_path(strength)[0] for _, strength in rings[1:]]
    game = ultimate_game("gravis", "berserk")
    others = [game.ally(0, rings[0][0] + 1), game.ally(0, rings[1][0] + 1), game.ally(0, reach + 1)]
    game.cast("berserk")
    game.tick(count=1 + (EVENTS["gravis_berserk"][0] if EVENTS["gravis_berserk"] else 0))
    near("farther from the blow the view shakes less", [value for other in others[:2] for value in other.rot], [value / 100 for place in first for value in place], 1e-9)
    check("and beyond its reach not at all", (others[2].rot, game.score("weapons.shake", others[2]) or 0), ((0.0, 0.0), 0))
    game.player.rot = (game.player.rot[0] + 30.0, game.player.rot[1])  # the player turns meanwhile
    game.tick(count=len(path))
    near("a player who turns meanwhile keeps their turn", game.player.rot, (30.0, 0.0), 1e-9)


# =============================================================== blocks and ground
def terrain():
    """How what the abilities send through the world meets the blocks and the ground
    (landryl/terrain.py, module weapons:terrain; docs/spells, "Blocks and ground")."""
    # --- an area hits the enemies it sees: a wall shields them, a gap or an open gate does not
    at = 1 + EVENTS["gladius_edge"][0]
    walls = (("no wall", {}, True),
             ("a wall two blocks high", {(0, 64, 2): STONE, (0, 65, 2): STONE}, False),
             ("a wall one block high, the eyes over it", {(0, 64, 2): STONE}, True),
             ("a fence under a block", {(0, 64, 2): "minecraft:oak_fence", (0, 65, 2): STONE}, False),
             ("a closed gate under a block", {(0, 64, 2): "minecraft:oak_fence_gate", (0, 65, 2): STONE}, False),
             ("an open gate under a block", {(0, 64, 2): "minecraft:oak_fence_gate[open=true]", (0, 65, 2): STONE}, True),
             ("the gap between two fences, under blocks", {(-1, 64, 2): "minecraft:oak_fence", (1, 64, 2): "minecraft:oak_fence", (-1, 65, 2): STONE, (0, 65, 2): STONE, (1, 65, 2): STONE}, True))
    seen = {}
    for label, blocks, _ in walls:
        game = play("gladius", "sweeping_edge")
        game.world.blocks.update(blocks)
        game.mob(0, 3)
        game.cast("sweeping_edge")
        game.tick(count=at)
        seen[label] = bool(game.hits())
    check("an area (Sweeping Edge) hits an enemy 3 blocks away it sees: not behind a wall, a fence, a closed gate; over a low wall, through an open gate, through the gap between two fences",
          seen, {label: hit for label, _, hit in walls})

    # --- a shot flies through an open gate, and stops at a closed one
    n = numbers("focus")
    thrown = 1 + EVENTS["focus_fireball"][0]
    shot = {}
    for label, gate in (("open", "minecraft:oak_fence_gate[open=true]"), ("closed", "minecraft:oak_fence_gate")):
        game = play("focus", "fireball")
        game.world.blocks.update({(0, 64, 4): gate, (0, 65, 4): gate})
        game.mob(0, 8)
        game.cast("fireball")
        game.tick(count=lands(thrown, 8, n["FIREBALL_SPEED"]) + 2)
        shot[label] = bool(game.hits())
    check("a shot (Fireball) goes through an open gate to the enemy behind it; a closed gate stops it, too far from the enemy for its burst", shot, {"open": True, "closed": False})

    # --- a line on the ground (Fissure) climbs a step of CLIMB blocks and goes down a drop of DROP
    at = 1 + EVENTS["gravis_fissure"][0]
    reached = {}
    for rise in (1, CLIMB, CLIMB + 1, -1, -DROP, -DROP - 1):
        game = play("gravis", "fissure")
        for z in range(3, 15):
            for y in range(64, 64 + rise):
                game.world.blocks[(0, y, z)] = STONE
            for y in range(64 + rise, 64):
                game.world.blocks[(0, y, z)] = "minecraft:air"
        enemy = game.mob(0, 6)
        enemy.pos = (enemy.pos[0], 64.0 + rise, enemy.pos[2])
        game.cast("fissure")
        game.tick(count=at)
        reached[rise] = bool(game.hits())
    check(f"fissure: its line follows the ground up a step of 1 or {CLIMB} blocks and down a drop of 1 or {DROP} to the enemy beyond; a step of {CLIMB + 1} or a drop of {DROP + 1} stops it",
          reached, {1: True, CLIMB: True, CLIMB + 1: False, -1: True, -DROP: True, -DROP - 1: False})

    def cracks_at(game):
        return sorted({round(where[1], 3) for e, where in effects_made(game) if model_of(e).startswith("weapons:vfx/crack")})

    game = play("gravis", "fissure")
    game.player.pos = (0.5, 66.0, 0.5)
    game.mob(0, 6, name="on the ground").pos = (0.5, 64.0, 6.5)
    game.cast("fissure")
    game.tick(count=at)
    check("fissure cast 2 blocks over the ground opens on the ground: the enemy on it is hit, its cracks lie on the ground", (bool(game.hits()), cracks_at(game)), (True, [64.08]))
    game = play("gravis", "fissure")
    for x in range(-2, 3):
        for z in range(-2, 14):
            game.world.blocks[(x, 63, z)] = "minecraft:oak_slab"
    game.player.pos = (0.5, 63.5, 0.5)
    game.cast("fissure")
    game.tick(count=at)
    check("fissure on a floor of slabs: its cracks lie on the top of the slabs", cracks_at(game), [63.58])

    # --- what lies on the ground lies on the top of a block that is not whole
    laid = {}
    for label, floor, standing in (("slabs", {(x, 63, z): "minecraft:oak_slab" for x in range(-5, 6) for z in range(-5, 6)}, 63.5),
                                   ("carpets", {(x, 64, z): "minecraft:white_carpet" for x in range(-5, 6) for z in range(-5, 6)}, 64.0625)):
        game = play("gladius", "consecration")
        game.world.blocks.update(floor)
        game.player.pos = (0.5, standing, 0.5)
        game.cast("consecration")
        game.tick(count=1 + EVENTS["gladius_consecrate"][0] + 1)
        laid[label] = sorted({round(e.pos[1], 4) for e in things(game, "weapons.thing")})
    check("consecration on a floor of slabs, of carpets: it lies on their top, not over it, not in it", laid, {"slabs": [63.5], "carpets": [64.0625]})

    # --- the beasts of Stampede climb a step of CLIMB blocks, not a higher one
    n = numbers("telum")
    trampled = {}
    for rise in (CLIMB, CLIMB + 1):
        game = ultimate_game("telum", "stampede")
        for z in range(4, 30):
            for x in (-1, 0, 1):
                for y in range(64, 64 + rise):
                    game.world.blocks[(x, y, z)] = STONE
        game.mob(0, 10).pos = (0.5, 64.0 + rise, 10.5)
        game.cast("stampede")
        game.tick(count=1 + EVENTS["telum_stampede"][0] + n["HERD_TICKS"] + 2)
        trampled[rise] = bool(game.hits())
    check(f"stampede: its beasts run up a step of {CLIMB} blocks to the enemy on it; a step of {CLIMB + 1} stops them", trampled, {CLIMB: True, CLIMB + 1: False})

    # --- each blast of Blast Rain falls on the ground of its own column
    game = ultimate_game("telum", "blast_rain")
    platform = {(x, z) for x in range(1, 8) for z in range(22, 40)}
    for x, z in platform:
        game.world.blocks.update({(x, 64, z): STONE, (x, 65, z): STONE})
    game.cast("blast_rain")
    game.tick(count=1 + EVENTS["telum_rain"][0] + n["RAIN_COUNT"] * n["RAIN_EVERY"] + 4)
    bursts = [where for e, where in effects_made(game) if model_of(e).startswith("weapons:vfx/burst_fire")]
    on = [(math.floor(x), math.floor(z)) in platform for x, _, z in bursts]
    over = {round(y - (66.0 if up else 64.0), 3) for (_, y, _), up in zip(bursts, on)}
    check("blast rain aimed at the air 30 blocks ahead: every blast falls on the ground of its column, on a platform of 2 blocks or at its foot",
          (len(bursts), sum(on) > 0, len(on) - sum(on) > 0, len(over)), (n["RAIN_COUNT"], True, True, 1))
    # under a roof 4 blocks up with the sky open over it, the arrows fall from the sky onto the roof
    game = ultimate_game("telum", "blast_rain")
    for x in range(-12, 13):
        for z in range(18, 44):
            game.world.blocks[(x, 68, z)] = STONE
    game.cast("blast_rain")
    game.tick(count=1 + EVENTS["telum_rain"][0] + n["RAIN_COUNT"] * n["RAIN_EVERY"] + 4)
    roofed = [where for e, where in effects_made(game) if model_of(e).startswith("weapons:vfx/burst_fire")]
    check("blast rain under a roof 4 blocks up, the sky open over it: every blast falls on the roof, as high over it as over open ground",
          (len(roofed), {round(y - 69.0, 3) for _, y, _ in roofed} == over), (n["RAIN_COUNT"], True))

    # --- Meteor falls on the ground under the point, from the sky onto what stands over it, from
    # under a cliff that reaches its height, and on an enemy on its way
    n = numbers("focus")
    meteor = 1 + EVENTS["focus_meteor"][0]
    game = ultimate_game("focus", "meteor")
    for x in range(-4, 5):
        for z in range(24, 37):
            for y in range(50, 64):
                game.world.blocks[(x, y, z)] = "minecraft:air"
    game.cast("meteor")
    game.tick(count=meteor + n["METEOR_FALL"] + 3)
    check("meteor aimed at the air over a pit 14 blocks deep: it falls to the bottom, and the crater burns there", [round(e.pos[1], 3) for e in things(game, "weapons.thing")], [50.0])
    for label, top in (("over a roof 6 blocks over the ground, the sky open over it: it falls from the sky and crashes on the roof, where the crater burns", 70),
                       ("under a cliff from 6 blocks over the ground up past its height: it falls from under the cliff down to the ground, where the crater burns",
                        64 + n["METEOR_HEIGHT"] + 2)):
        game = ultimate_game("focus", "meteor")
        for x in range(-3, 4):
            for z in range(27, 35):
                for y in range(70, top + 1):
                    game.world.blocks[(x, y, z)] = STONE
        game.cast("meteor")
        heights = []
        for _ in range(meteor + n["METEOR_FALL"] + 3):
            game.tick()
            heights += [e.pos[1] for e in game.world.entities if e.type == "minecraft:item_display" and model_of(e) == "weapons:thing/meteor"]
        crater = [round(e.pos[1], 3) for e in things(game, "weapons.thing")]
        if top == 70:
            check(f"meteor {label}", (bool(heights) and max(heights) > 71, crater), (True, [71.0]))
        else:
            check(f"meteor {label}", (bool(heights) and max(heights) < 70, crater), (True, [64.0]))
    first = {}
    for label, right in (("under it", 0), ("beside it", 3)):
        game = ultimate_game("focus", "meteor")
        game.mob(right, 30, name=label)
        game.cast("meteor")
        game.tick(count=meteor + n["METEOR_FALL"] + 3)
        first[label] = min(tick for tick, _, _ in named(game.hits())) if game.hits() else None
    meet = math.ceil((n["METEOR_HEIGHT"] - 1 - SIZES["minecraft:zombie"][1]) / (n["METEOR_HEIGHT"] / n["METEOR_FALL"]))
    check("meteor: an enemy under it stops it where it meets the enemy's head, sooner than the ground", None if None in first.values() else first["beside it"] - first["under it"], n["METEOR_FALL"] - meet)


# =============================================================== the charge of the ultimate
def charged(game):
    """The displays of the charge of an ultimate."""
    return [e for e in effects(game) if CHARGING in e.tags]


def shift(game, ticks, sneaking=True, attack=False):
    """`ticks` game ticks with Shift held or not, and the attack button: how many displays of
    a charge there are after each."""
    game.player.sneaking = sneaking
    seen = []
    for _ in range(ticks):
        game.world.run("weapons:ability/key", game.context())
        game.tick(hold=attack)
        seen.append(len(charged(game)))
    return seen


def held_at(shown):
    """Where a display is taking the grip of its weapon (the translation it was last given),
    and in how many ticks."""
    place = shown.nbt.getCompoundOrEmpty("transformation").getListOrEmpty("translation")
    return tuple(round(float(place.getFloatOr(axis, 0.0)), 4) for axis in range(3)), int(shown.nbt.getIntOr("interpolation_duration", 0))


def pose_of(name, tick):
    """The same for the pose a move is going to at a tick (landryl/moves.py): the last step of its
    animation that has started."""
    step = [step for step in ANIMATIONS[name].steps() if step.tick <= tick][-1]
    return tuple(round(float(value), 4) for value in step.nbt["transformation"]["translation"]), int(step.nbt["interpolation_duration"])


def charge():
    """What is shown around a player who holds Shift for the ultimate in use
    (weapons:ability/charge/*, landryl/abilities.py CHARGE_*), and the weapon raised on its
    display meanwhile (the moves <category>_ultimate, landryl/moves.py)."""
    def ready(category, key):
        """A player who could cast the ultimate, and has been in the world for a tick (an
        effect that follows a player knows them by a number they get on their first tick)."""
        game = ultimate_game(category, key)
        game.tick()
        return game

    for category, key, palette, cast_move in (("gravis", "berserk", "blood", "gravis_berserk"), ("focus", "arcane_surge", "arcane", "focus_surge"), ("hasta", "tidal_wave", "water", "hasta_tide")):
        game = ready(category, key)
        seen = shift(game, 10)
        raised = f"{category}_ultimate"
        check(f"{key}: the weapon goes up on its display from the first tick of the hold, hidden in the hand; nothing waits for that move",
              (game.moves(), len(game.displays()), game.hidden(), game.score("weapons.busy")), ([(1, raised)], 1, True, 0))
        check(f"{key}: after {GATHER_RAISE} ticks it is in the pose it is charged in, and goes on from there",
              (held_at(game.displays()[0]), pose_of(raised, 9)[0] != pose_of(raised, 0)[0]), (pose_of(raised, 9), True))
        move_to(game, 3, 2)
        seen += shift(game, ULTIMATE_HOLD - 11)
        made = [f"circle_{palette}_ground", f"orb_{palette}_board", *[f"ring_{palette}_ground"] * len(CHARGE_RINGS), *[f"spark_{palette}_board"] * len(CHARGE_SPARK_TICKS)]
        check(f"{key}: Shift held with the ultimate ready shows its charge, in its colours: a circle on the ground, an orb, the rings that close in, the sparks that rise",
              models(game), sorted(made))
        check(f"{key}: from the first tick of the hold, and for as long as it lasts", (seen[0], min(seen) >= 2, game.score("weapons.charging") >= 1), (3, True, True))
        check(f"{key}: the charge follows the player", ({tuple(round(value, 3) for value in e.pos) for e in charged(game)}, {game.world.score(e, "weapons.vfx.owner") for e in charged(game)}),
              ({tuple(round(value, 3) for value in game.player.pos)}, {game.score("weapons.pid")}))
        seen = shift(game, 2)
        check(f"{key}: when the ultimate is cast the charge is over, and was not let go",
              (seen, game.score("weapons.charging"), calls(game, f"weapons:ability/{category}/{key}"), calls(game, "weapons:ability/charge/let_go"), game.score("weapons.super")),
              ([0, 0], 0, 1, 0, 2 * SUPER_PER_TICK))
        check(f"{key}: the ultimate starts on the tick after the hold, no later for the raised weapon, and its move takes the display",
              (game.moves(), len(game.displays())), ([(1, raised), (ULTIMATE_HOLD + 1, cast_move)], 1))

    game = ready("gravis", "berserk")
    seen = shift(game, 10) + shift(game, 2, sneaking=False)
    check("Shift let go too soon: the charge goes at once and nothing is cast",
          (seen[9] >= 2, seen[10:], game.score("weapons.charging"), calls(game, "weapons:ability/charge/let_go"), calls(game, "weapons:ability/gravis/berserk"), game.score("weapons.super")),
          (True, [0, 0], 0, 1, 0, SUPER_FULL))
    check("Shift let go too soon: the weapon goes back to where an attack leaves it, and its move is over",
          (held_at(game.displays()[0]), game.score("weapons.move")), ((pose_of("gravis_ultimate", 0)[0], LOWER_TICKS), 0))
    game.tick(count=LINGER_TICKS)
    check("and a moment later it is in the hand again", (len(game.displays()), game.hidden()), (0, False))
    seen = shift(game, ULTIMATE_HOLD + 1)
    check("held again, it charges again from the start and casts", (seen[0], seen[-1], calls(game, "weapons:ability/gravis/berserk")), (3, 0, 1))

    game = ultimate_game("gravis", "berserk", nodes=["fissure"])
    game.tick()
    game.cast("fissure")
    shift(game, 12)
    started = game.moves()
    check("an ability cast as the hold starts is not cut short: its move takes the display, its blow lands, then the weapon goes up again",
          ([move for _, move in started], calls(game, "weapons:ability/gravis/fissure/open"), started[-1][0] > started[1][0] + EVENTS["gravis_fissure"][0]),
          (["gravis_ultimate", "gravis_fissure", "gravis_ultimate"], 1, True))

    game = ready("gravis", "berserk")
    seen = shift(game, 6) + shift(game, 4, attack=True)
    check("the attack button pressed during the hold: the charge goes, nothing is cast", (seen[5] >= 2, seen[-1], game.score("weapons.charging"), calls(game, "weapons:ability/gravis/berserk")), (True, 0, 0, 0))

    game = ready("gravis", "berserk")
    game.world.set_score(game.player, "weapons.super", 0)
    seen = shift(game, ULTIMATE_HOLD + 2)
    check("the super not full: no charge is shown", (max(seen), game.score("weapons.charging") or 0, models(game)), (0, 0, []))
    game = Game(WEAPON["gravis"], nodes=["berserk"])
    game.tick()
    game.world.set_score(game.player, "weapons.super", SUPER_FULL)
    seen = shift(game, ULTIMATE_HOLD + 2)
    check("no ultimate in use: no charge is shown", (max(seen), game.score("weapons.charging") or 0, models(game)), (0, 0, []))

    game = ready("gravis", "berserk")
    shift(game, 8)
    give(game.player, "test_acies", 2, slot="hotbar.1")
    game.player.selected = 1
    game.check()
    check("the weapon changed during the hold: the charge of the old one goes, and Shift counts again from the start",
          (len(charged(game)), game.score("weapons.charging"), game.score("weapons.sneak_t")), (0, 0, 0))


def made_to_show(game):
    """How many display entities a game made only to be seen: the effects made as new
    displays (weapons:vfx/new/<n>: not the look a projectile or a totem was given), and the
    blocks, the cracks and the pieces of the heaved ground (weapons:impact)."""
    new = sum(count for name, count in game.world.calls.items() if name.startswith("weapons:vfx/new/"))
    ground = sum(1 for _, what, entity, _ in game.world.log if what == "summon" and "weapons.heave" in entity.tags)
    return new, ground


def kinds_made(game):
    """How many entities of each type a game summoned."""
    return Counter(entity.type for _, what, entity, _ in game.world.log if what == "summon")


def trenches_laid(game):
    """How many markers a game summoned to lay a trench of heaved ground (weapons.trench):
    they are there only for the ground that is seen."""
    return sum(1 for _, what, entity, _ in game.world.log if what == "summon" and "weapons.trench" in entity.tags)


def displays():
    """The option of the world for the display entities (landryl/vfx.py DISPLAYS, a score). At 0
    nothing is made only to be seen: no effect, no heaved ground. Everything else is as with
    them: who is hit, when and for how much, and what is left in the world to work with (a
    projectile, a totem, the weapon an attack shows). Each attack, ability and ultimate is
    played twice over ground that heaves, enemies around: with the option on, and off."""
    game = Game("test_gladius")
    check("option: after the first /reload it is 1: the display entities are made", game.world.score(DISPLAYS, OPTIONS), 1)
    for value in (0, 7):
        game.world.set_score(DISPLAYS, OPTIONS, value)
        game.world.run("weapons:load", ORIGIN)
        check(f"option: /reload keeps the value somebody gave it ({value})", game.world.score(DISPLAYS, OPTIONS), value)
    game = Game("test_gladius")
    game.world.set_score(DISPLAYS, OPTIONS, 0)
    game.mob(0, 2)
    game.tick(hold=True)
    check("displays off: an attack still shows its weapon, in the place of the held one", (len(game.displays()), game.hidden()), (1, True))
    seen = [0, 0]
    for category in WEAPON:
        for key in [None, *ABILITIES[category], *ULTIMATES[category]]:
            played = {}
            for option in (1, 0):
                game = play(category, key) if key else Game(WEAPON[category])
                lay(game)
                for right, ahead in ((0, 2), (2, 5), (-2, 6), (0, 9)):
                    game.mob(right, ahead)
                game.world.set_score(DISPLAYS, OPTIONS, option)
                if key:
                    game.cast(key, test=True)
                    game.tick(count=200)
                else:
                    game.tick(hold=True, count=3 * cooldown(game))
                    game.tick(count=40)
                played[option] = game
            name = f"{category} {key or 'attacks'}"
            shown_on = made_to_show(played[1])
            seen[0] += shown_on[0]
            seen[1] += shown_on[1]
            check(f"displays off: {name} makes no display entity that is only seen (effects, heaved ground)", made_to_show(played[0]), (0, 0))
            check(f"displays off: {name} hits whom it hits with them, when, and for as much", named(played[0].hits()), named(played[1].hits()))
            rest = kinds_made(played[1])
            rest["minecraft:item_display"] -= sum(shown_on)
            rest["minecraft:marker"] -= trenches_laid(played[1])
            check(f"displays off: {name} leaves in the world what it leaves with them, but for those", +kinds_made(played[0]), +rest)
    check("with the option on, those attacks and abilities show effects and heave the ground: the cases above compare something", (seen[0] > 300, seen[1] > 300), (True, True))
    print(f"     display entities made only to be seen by one use of each attack, ability and ultimate with the option on: {seen[0]} effects, {seen[1]} of heaved ground")


def display_limit():
    """The most displays of the look of the damage that stay at once (landryl/vfx.py
    DISPLAY_LIMIT, a score): the heaved ground and the cracks drawn on the ground. At the end of
    a tick that made some, the oldest go: the heaved ground first among those of one age, by
    chance among them. No other effect goes: the circles and the models show where the
    abilities are."""
    game = Game("test_gladius")
    check("most displays: after the first /reload it is 300", game.world.score(DISPLAY_LIMIT, OPTIONS), DISPLAY_LIMIT_FIRST)
    game.world.set_score(DISPLAY_LIMIT, OPTIONS, 40)
    game.world.run("weapons:load", ORIGIN)
    check("most displays: /reload keeps the value somebody gave it", game.world.score(DISPLAY_LIMIT, OPTIONS), 40)

    def lay_display(tag, objective, age, name):
        shown = Entity("item_display", (0.5, 64.0, 2.5))
        shown.tags |= {tag, name}
        game.world.set_score(shown, objective, age)
        game.world.entities.append(shown)

    game = Game("test_gladius")
    # cracks on the ground of ages 9, 7, 7, 3 and 1; heaved ground made 7, 7 and 1 ticks ago
    # (weapons.heave counts the tick it was made in: 8, 8 and 2); and the circle of an ability,
    # older than all of them
    for index, age in enumerate((9, 7, 7, 3, 1)):
        lay_display(CRACKED, "weapons.vfx.age", age, f"cracks{index}_{age}")
    for index, heave in enumerate((8, 8, 2)):
        lay_display("weapons.heave", "weapons.heave", heave, f"ground{index}_{heave - 1}")
    lay_display("weapons.vfx", "weapons.vfx.age", 50, "circle_50")

    def left():
        return sorted(name for e in game.world.entities for name in e.tags if name.startswith(("cracks", "ground", "circle")))

    game.world.set_score(DISPLAY_LIMIT, OPTIONS, 5)
    game.world.set_score("#damage_look.made", "weapons.calc", 1)
    game.world.run("weapons:vfx/limit", ORIGIN)
    check("most displays: 8 of the look of the damage for 5 at most: the oldest cracks go, then the ground as old as the next cracks, before them; the circle stays",
          left(), sorted(["circle_50", "cracks1_7", "cracks2_7", "cracks3_3", "cracks4_1", "ground2_1"]))
    game.world.set_score(DISPLAY_LIMIT, OPTIONS, 4)
    game.world.set_score("#damage_look.made", "weapons.calc", 1)
    game.world.run("weapons:vfx/limit", ORIGIN)
    check("most displays: one too many, two as old: one of them goes, by chance; the circle stays",
          (len(left()), len([name for name in left() if name.endswith("_7")]), "circle_50" in left()), (5, 1, True))

    # 0 at most: the cracks Fissure draws along its line go at the end of the tick that made them;
    # the cracks that announce Cataclysm, and its ring, are not counted and stay
    game = play("gravis", "fissure")
    game.world.set_score(DISPLAY_LIMIT, OPTIONS, 0)
    game.cast("fissure")
    game.tick(count=1 + EVENTS["gravis_fissure"][0] + 1)
    drawn = [entity for entity, _ in effects_made(game) if "crack" in model_of(entity)]
    check("most displays: at 0, the cracks of Fissure are drawn, tagged as the look of the damage, and go",
          (len(drawn) > 0, all(CRACKED in e.tags for e in drawn), [e for e in effects(game) if CRACKED in e.tags]), (True, True, []))
    game = ultimate_game("gravis", "cataclysm")
    game.world.set_score(DISPLAY_LIMIT, OPTIONS, 0)
    game.cast("cataclysm")
    game.tick(count=1 + EVENTS["gravis_cataclysm"][0] + 5)
    announced = [e for e in effects(game) if "crack" in model_of(e)]
    check("most displays: at 0, the cracks that announce Cataclysm and its ring stay until it erupts",
          (len(announced) > 0, [e for e in announced if CRACKED in e.tags], any("ring" in model_of(e) for e in effects(game))), (True, [], True))

    # a Meteor that heaves more ground than the most: the oldest go, as many as the most stay
    n = numbers("focus")
    seen = {}
    for most in (100, 100000):
        game = ultimate_game("focus", "meteor")
        lay(game, reach=24)
        game.mob(0, 12)
        game.world.set_score(DISPLAY_LIMIT, OPTIONS, most)
        game.cast("meteor")
        game.tick(count=1 + EVENTS["focus_meteor"][0] + n["METEOR_FALL"] + 2)
        seen[most] = len([e for e in game.world.entities if e.type == "minecraft:item_display" and {CRACKED, "weapons.heave"} & e.tags])
    check("most displays: a Meteor makes more than 100 of them; with the most at 100, 100 at most stay", (seen[100000] > 100, seen[100] <= 100), (True, True))


def admin():
    """The substats an item can have (landryl/weapon.py): every one of the catalog, those its
    definition names in their ranges, the others in their starting ranges (a raw value of a lower
    tier: the Solis range times its share). The picker of the admin panel lists them; the Damage
    substats only of the elements of the copy (Elemental: the five base ones)."""
    game = Game("test_telum")
    models = game.world.storage["weapons:db"].getCompoundOrEmpty("models")
    stats = models.getCompoundOrEmpty("test_telum").getCompoundOrEmpty("stats")

    def bounds(model_stats, key):
        found = model_stats.getCompoundOrEmpty(key)
        return int(found.getIntOr("min", 0)), int(found.getIntOr("max", 0))

    check("admin: every substat of the catalog can be placed on Test Telum", stats.size(), len(IDENTIFICATIONS))
    check("admin: its own Light Damage keeps the range of its definition", bounds(stats, "light_damage"), (10, 45))
    check("admin: a substat it does not name takes its starting range", bounds(stats, "spell_range"), SOLIS_RANGES["spellRange"])
    base = sum(category_damage("telum", "solis", "Normal")) / 2
    check("admin: the raw Damage of another element: 8-12% of the base damage of a Solis telum",
          bounds(stats, "earth_damage_raw"), tuple(math.floor(base * share / 100 + 0.5) for share in RAW_DAMAGE_SHARE))
    low, high = SOLIS_RANGES["rawHealth"]
    check("admin: Cinis Test Telum: a raw substat is the Solis range times its share",
          bounds(models.getCompoundOrEmpty("test_telum__cinis").getCompoundOrEmpty("stats"), "health"),
          (math.floor(low * RAW_TIER_SHARE["cinis"] + 0.5), math.floor(high * RAW_TIER_SHARE["cinis"] + 0.5)))

    def picked(damage):
        """What the picker of slot 1 lists for the held copy with that base damage."""
        weapon = game.player.items[game.player.slot("weapon.mainhand")]["components"]["minecraft:custom_data"].getCompoundOrEmpty("weapon")
        weapon.put("damage", snbt(damage))
        game.world.log.clear()
        game.world.run("weapons:admin/pick/stat/1", game.context())
        return " ".join(text for _, what, _, text in game.world.log if what == "tellraw")

    earth = picked('{earth: {min: 200, max: 280}}')
    check("admin: an Earth copy lists Earth Damage, % and raw, and no other element's Damage",
          (earth.count("[Earth Damage]"), " 5..30%" in earth, any(f"[{name} Damage]" in earth for name in ("Light", "Air", "Fire", "Water", "Thunder", "Darkness"))),
          (2, True, False))
    check("admin: it lists the rest of the catalog too, the Defence of every element among them",
          all(f"[{name}]" in earth for name in ("Spell Range", "Critical Rate", "Max Mana", "Air Defence", "Health Regen Raw")), True)
    elemental = picked('{elemental: {min: 200, max: 280}}')
    check("admin: an Elemental copy lists the Damage of the five base elements, not Light or Darkness",
          ([elemental.count(f"[{name} Damage]") for name in ("Earth", "Thunder", "Water", "Fire", "Air")], "[Light Damage]" in elemental, "[Darkness Damage]" in elemental),
          ([2] * 5, False, False))


if __name__ == "__main__":
    wanted = sys.argv[1:]
    cases = [pushes, casting, cooldowns, sub_effects, loadout, palettes, models_3d, hud, ultimates, acies, gladius, gravis, hasta, telum, focus, movesets, hit_effects, blows, terrain, charge, displays,
             display_limit, admin]
    run(*[case for case in cases if not wanted or case.__name__ in wanted])
