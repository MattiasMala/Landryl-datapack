"""The Shadow style of the Acies tree (tools/check_nodes.py acies_shadow): its sub effects
and keystone (Lurker, Echo of Night, One by One, Dark Pool, Unseen), and the reworked Shadow
Double: the double follows its owner, walks to an enemy and stabs it alone, and repeats the
abilities and ultimates its owner casts, with or without an enemy near it, every hit of it
at the factor of the double, its effects the player's own in the shadow palette."""
import math
import re
from pathlib import Path

from check_abilities import PACED, CRIT, EVENTS, PLAIN, WEAPON, amounts, effects_made, let_go, model_of, move_to, named, numbers, play, swing, taunts, things
from game.player import Game
from game.report import check, near
from landryl.abilities import MANA_REGEN, MANA_UNIT, ability_mana
from landryl.combat import cooldown_ticks
from landryl.moves import ANIMATIONS, LINGER_TICKS, MOVES, move_id
from landryl.palette import PALETTES

ROOT = Path(__file__).resolve().parents[2]
L = 1 + EVENTS["acies_double"][0]  # the tick the double is left after a cast on tick 0


def node_numbers():
    """The constants of the style's module (the numbers the texts do not give)."""
    text = (ROOT / "src/data/weapons/module/nodes/acies_shadow.bolt").read_text(encoding="utf-8")
    return {name: float(value) if "." in value else int(value) for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", text, re.M)}


def hits_on(game, name):
    return [(tick, amount) for tick, hit, amount in named(game.hits()) if hit == name]


def with_double(extra=()):
    """A game whose player left their double at (0.5, 64, 0.5), the move over."""
    game = play("acies", "shadow_double", nodes=list(extra))
    game.cast("shadow_double")
    game.tick(count=L + 10)
    return game


def lurked(enemy):
    return ("minecraft:follow_range", "weapons:lurker") in enemy.modifiers


def mannequin_perch():
    """Where a passenger sits on the double, above its feet: the mannequin's passenger
    attachment point, read from the game's own entity dimensions. A display that rides the
    double must be lowered by this to sit at the same height of the body as on the player."""
    from game import jvm
    jvm.start()
    from net.minecraft.core.registries import BuiltInRegistries
    from net.minecraft.resources import Identifier
    from net.minecraft.world.entity import EntityAttachment
    dims = BuiltInRegistries.ENTITY_TYPE.getValue(Identifier.fromNamespaceAndPath("minecraft", "mannequin")).getDimensions()
    for field in dims.getClass().getDeclaredFields():
        field.setAccessible(True)
        if "EntityAttachments" in str(field.getType()):
            return round(float(field.get(dims).get(EntityAttachment.PASSENGER, 0, 0.0).y()), 3)
    raise AssertionError("the mannequin's dimensions declare no attachment points")


def effect_signature(entity):
    """What an effect display is and where it sits: ((sprite, kind, scale), (translation,
    palette, vehicle)), the sprite without its palette suffix."""
    model = model_of(entity)
    name = model.split("/", 1)[1]
    kind = "model"
    if model.startswith("weapons:vfx/"):
        name, _, kind = name.rpartition("_")
    palette = None
    for known in PALETTES:
        if name.endswith(f"_{known}"):
            name, palette = name.removesuffix(f"_{known}"), known
            break
    box = entity.nbt.getCompoundOrEmpty("transformation")
    translation = tuple(round(float(box.getListOrEmpty("translation").getFloatOr(axis, 0.0)), 3) for axis in range(3))
    scale = tuple(round(float(box.getListOrEmpty("scale").getFloatOr(axis, 0.0)), 3) for axis in range(3))
    return (name, kind, scale), (translation, palette, entity.vehicle)


# =============================================================== Lurker
def lurker():
    b, c = PLAIN["acies"], node_numbers()
    game = Game(WEAPON["acies"], nodes=["lurker"])
    prey = game.mob(0, 2, name="prey")
    game.world.light = c["LURKER_LIGHT"]
    swing(game)
    check("lurker: in the dark (light 7 or lower) a stab deals 20% more", amounts(game, "prey"), [b * c["LURKER_MORE"] // 1000])
    check("lurker: an enemy near a lurking player notices half as far (its follow range is halved)", lurked(prey), True)
    game.world.light = c["LURKER_LIGHT"] + 1
    game.tick(count=2)
    check("lurker: in the light (8 or more) the enemy's senses come back", lurked(prey), False)
    swing(game)
    check("lurker: and the stabs are plain again", amounts(game, "prey")[-1], b)
    game = Game(WEAPON["acies"])
    prey = game.mob(0, 2, name="prey")
    game.world.light = 4
    swing(game)
    check("lurker: nothing without the node", (amounts(game, "prey"), lurked(prey)), ([b], False))


# =============================================================== Echo of Night
def echo_of_night():
    b, c = PLAIN["acies"], node_numbers()

    def shadows(game):
        return [e for e in things(game, "weapons.thing") if e.type == "minecraft:mannequin" and "weapons.double" not in e.tags]

    game = play("acies", "shadow_double", nodes=["echo_of_night"])
    game.mob(0, 2, health=1.0, name="victim")
    game.mob(0, 6, name="next")
    game.cast("shadow_double")
    game.tick(count=L + 1)  # the double's first stab of its own kills the victim
    check("echo of night: an enemy killed by the double rises as a shadow where it fell", [e.pos for e in shadows(game)], [(0.5, 64.0, 2.5)])
    # the shadow walks to the next enemy (4 blocks away: 4 steps of 0.25 to be in reach of 3)
    # and stabs it at ECHO_FACTOR
    game.tick(count=12)
    check("echo of night: the shadow fights for its owner", hits_on(game, "next")[:1], [(L + 6, b * c["ECHO_FACTOR"] // 1000)])
    game.tick(count=c["ECHO_TICKS"])
    check("echo of night: the shadow is gone after 4 s", shadows(game), [])

    game = play("acies", "shadow_double")
    game.mob(0, 2, health=1.0, name="victim")
    game.cast("shadow_double")
    game.tick(count=L + 3)
    check("echo of night: no shadow without the node", shadows(game), [])

    game = Game(WEAPON["acies"], nodes=["echo_of_night"])
    game.mob(0, 2, health=1.0, name="victim")
    swing(game)
    check("echo of night: an enemy the player kills themselves raises no shadow", things(game, "weapons.thing"), [])


# =============================================================== One by One
def one_by_one():
    c = node_numbers()
    free = "weapons.a.one_by_one_free"
    cost = ability_mana("acies", "shadowstep", 4) * MANA_UNIT

    # a kill within 3 s of Shadowstep earns one free step, once: the second kill earns nothing
    game = play("acies", "shadowstep", nodes=["one_by_one"])
    game.world.set_score(game.player, "weapons.id.manaRegen", -MANA_REGEN)  # the pool stands still
    full = game.score("weapons.mana_max") * MANA_UNIT
    game.mob(0, 6, health=1.0, name="prey")
    game.cast("shadowstep")
    game.tick()
    check("one by one: the step spends its mana, and starts no cooldown (it has none)",
          (full - game.score("weapons.mana"), game.score("weapons.cd.acies.shadowstep")), (cost, None))
    swing(game)  # the stab from behind kills the prey
    check("one by one: a kill within 3 s of Shadowstep makes the next one cost no mana", game.score(free), 1)
    game.world.set_score(game.player, free, 0)
    game.mob(0, -2, health=1.0, name="second")  # 2 blocks ahead of the turned player
    swing(game)
    check("one by one: one kill, one step: a second kill earns nothing", game.score(free) or 0, 0)

    # the free step: cast with the mana short, and nothing spent
    game = play("acies", "shadowstep", nodes=["one_by_one"])
    game.world.set_score(game.player, "weapons.id.manaRegen", -MANA_REGEN)
    game.mob(0, 6, health=1.0, name="prey")
    game.cast("shadowstep")
    game.tick()
    swing(game)  # the kill earns the free step
    game.world.set_score(game.player, "weapons.rc.acies.shadowstep", 0)  # the guard is over by then in a real fight
    game.world.set_score(game.player, "weapons.mana", 0)
    game.mob(0, 2, health=1.0, name="next")
    game.cast("shadowstep", wait=True)
    game.tick(count=3)
    check("one by one: the free step is cast with no mana at all, spends none, and is used up",
          (game.score("weapons.mana"), game.score(free)), (0, 0))

    # a kill after the 3 s earns nothing
    game = play("acies", "shadowstep", nodes=["one_by_one"])
    game.mob(0, 6, name="prey")
    game.cast("shadowstep")
    game.tick(count=c["ONE_BY_ONE_TICKS"] + 5)
    move_to(game, 0, 0, yaw=0)
    game.mob(0, 2, health=1.0, name="late")
    swing(game)
    check("one by one: a kill after the 3 s earns nothing", game.score(free) or 0, 0)

    # a kill by the double does not count (its hits carry #p.image)
    game = play("acies", "shadow_double", nodes=["one_by_one", "shadowstep"])
    game.mob(0, -2, health=1.0, name="victim")  # by the double, behind the player's view
    game.mob(0, 6, name="prey")
    game.cast("shadow_double")
    game.tick(count=L)
    game.cast("shadowstep")
    game.tick(count=20)  # the step runs its timer; the double stabs the victim dead
    check("one by one: the double made the kill", len(hits_on(game, "victim")) >= 1, True)
    check("one by one: a kill by the double does not count",
          (game.score(free) or 0, game.score("weapons.a.one_by_one") > 0), (0, True))

    # Vanishing Strike starts the timer too
    game = Game(WEAPON["acies"], nodes=["vanishing_strike", "one_by_one"])
    game.mob(0, 2, name="prey")
    for _ in range(3):
        swing(game)
    game.tick(hold=True, count=1)  # the fourth stab: behind the enemy
    game.tick(count=2)
    check("one by one: Vanishing Strike's step starts the timer", game.score("weapons.a.one_by_one") > 0, True)

    # nothing without the node
    game = play("acies", "shadowstep")
    game.mob(0, 6, health=1.0, name="prey")
    game.cast("shadowstep")
    game.tick()
    swing(game)
    check("one by one: nothing without the node", game.score(free) or 0, 0)


# =============================================================== Dark Pool
def dark_pool():
    b, n, c = PACED["acies"], numbers("acies"), node_numbers()
    kill = 2 + EVENTS["acies_umbral"][0]  # the first cut of the blades, one tick after they rise

    game = play("acies", "umbral_blades", nodes=["dark_pool"])
    game.mob(0, 1.5, health=1.0, name="victim")
    game.mob(1.5, 1.5, name="bystander")  # out of the blades' reach, inside the pool
    game.cast("umbral_blades")
    game.tick(count=kill)
    pools = [e for e in things(game, "weapons.thing") if e.type == "minecraft:item_display"]
    check("dark pool: a pool stays where the enemy died to the blades of shadow", [e.pos for e in pools], [(0.5, 64.0, 2.0)])
    first = kill + c["POOL_EVERY"] - 1
    game.tick(count=c["POOL_TICKS"] + 5)
    check("dark pool: enemies in it take 40% each second for 4 s", hits_on(game, "bystander"),
          [(first + c["POOL_EVERY"] * bite, b * c["POOL_FACTOR"] // 1000) for bite in range(4)])
    check("dark pool: the pool is gone afterwards", things(game, "weapons.thing"), [])

    game = play("acies", "umbral_blades")
    game.mob(0, 1.5, health=1.0, name="victim")
    game.mob(1.5, 1.5, name="bystander")
    game.cast("umbral_blades")
    game.tick(count=kill + c["POOL_TICKS"])
    check("dark pool: nothing without the node", (things(game, "weapons.thing"), hits_on(game, "bystander")), ([], []))

    game = Game(WEAPON["acies"], nodes=["dark_pool"])
    game.mob(0, 2, health=1.0, name="victim")
    swing(game)
    check("dark pool: an enemy that dies to anything else leaves no pool", things(game, "weapons.thing"), [])


# =============================================================== Unseen
def unseen():
    b = PLAIN["acies"]
    game = Game(WEAPON["acies"], nodes=["unseen"])
    watcher = game.mob(0, 2, name="watcher")
    watcher.target = game.player  # the model has no minds: the target a taunt would set
    swing(game)
    check("unseen: 15% less to an enemy that is targeting the player", amounts(game, "watcher"), [b * 850 // 1000])

    game = Game(WEAPON["acies"], nodes=["unseen"])
    game.mob(0, 2, name="oblivious")
    swing(game)
    check("unseen: 25% more to an enemy that is not targeting the player", amounts(game, "oblivious"), [b * 1250 // 1000])

    game = Game(WEAPON["acies"], nodes=["unseen"])
    busy = game.mob(0, 2, name="busy")
    busy.target = game.mob(4, 4, name="someone else")
    swing(game)
    check("unseen: an enemy after someone else is not after the player", amounts(game, "busy"), [b * 1250 // 1000])

    game = Game(WEAPON["acies"])
    watcher = game.mob(0, 2, name="watcher")
    watcher.target = game.player
    swing(game)
    check("unseen: nothing without the node", amounts(game, "watcher"), [b])


# =============================================================== Shadow Double: the ally
def shadow_double_fights():
    b, n = PLAIN["acies"], numbers("acies")

    # it follows its owner
    game = with_double()
    move_to(game, 0, 6)
    game.tick(count=12)
    near("shadow double: it walks after its owner, 0.25 blocks a tick, and stops 3 blocks away", things(game, "weapons.double")[0].pos, (0.5, 64.0, 3.5), 0.01)
    game.tick(count=5)
    near("shadow double: close enough, it stands", things(game, "weapons.double")[0].pos, (0.5, 64.0, 3.5), 0.01)
    move_to(game, 0, 25)
    game.tick()
    double = things(game, "weapons.double")[0]
    check("shadow double: left more than 16 blocks behind, it is put back at its owner's side", math.dist(double.pos, game.player.pos) <= 2.0, True)

    # it walks to an enemy and stabs it alone, at the rhythm of the main attack
    game = with_double()
    start = game.world.tick
    game.mob(0, 6, name="prey")
    interval = cooldown_ticks()[game.score("weapons.speed_tier")]
    game.tick(count=13 + interval + 1)
    first = start + 13  # 12 steps of 0.25 from 6 blocks away to be in reach of 3
    check("shadow double: it walks to the enemy and stabs it alone, 40% at the rhythm of the main attack",
          hits_on(game, "prey")[:2], [(first, b * 400 // 1000), (first + interval, b * 400 // 1000)])

    # never through walls
    game = with_double()
    game.mob(0, 6, name="prey")
    for wall_x in range(-3, 4):
        for wall_y in (64, 65):
            game.world.solid.add((wall_x, wall_y, 2))
    game.tick(count=30)
    double = things(game, "weapons.double")[0]
    check("shadow double: it walks only through free space (a wall two blocks high stops it)", (double.pos[2] < 2.0, hits_on(game, "prey")), (True, []))


# =============================================================== Shadow Double: the repeats
def shadow_double_repeats():
    b, n = PACED["acies"], numbers("acies")
    D = n["DOUBLE_FACTOR"]
    dstab = b * D // 1000  # a stab it repeats of an ability of its owner
    own = PLAIN["acies"] * D // 1000  # a stab of its own, at the rhythm of the main attack: one hit of the weapon

    # nothing of it without a double standing
    game = play("acies", "shadow_double")
    game.mob(2.5, 0.5, name="prey")
    game.cast("puncture", test=True)
    game.tick(count=6)
    check("the double repeats: nothing without a double", (game.hits(), things(game, "weapons.double")), ([], []))

    # Puncture: a critical stab at its target, 180% at the double's factor
    game = with_double()
    game.mob(2.5, 0.5, name="prey")
    game.cast("puncture", test=True)
    T = game.world.tick + 1
    game.tick(count=3)
    check("the double repeats Puncture: a critical stab at its target for 72%", hits_on(game, "prey"),
          [(T, b * (n["PUNCTURE_FACTOR"] * D // 1000) // 1000 * CRIT // 1000)])

    # Whirling Blades: a dash of 6 blocks towards its target, one block a tick
    # (DOUBLE_DASH_TICKS ticks), 120% at its factor to each enemy it passes, once each
    game = with_double()
    game.mob(0, 3, name="near the dash"), game.mob(0, 6, name="far on the dash")
    game.cast("whirling_blades", test=True)
    T = game.world.tick + 1
    game.tick(count=1)
    cut = b * (n["WHIRL_FACTOR"] * D // 1000) // 1000
    near("the double repeats Whirling Blades: the dash takes more than one tick (one block on its first)",
         things(game, "weapons.double")[0].pos, (0.5, 64.0, 1.5), 0.01)
    check("the double repeats Whirling Blades: the first enemy is cut as it passes, 48%, once",
          sorted(hits_on(game, "near the dash")), [(T, cut)])
    game.tick(count=int(n["DOUBLE_DASH_TICKS"]) - 1)
    check("the double repeats Whirling Blades: each enemy on the dash is cut once, in its own tick",
          sorted(hits_on(game, "near the dash") + hits_on(game, "far on the dash")), [(T, cut), (T + 3, cut)])
    near("the double repeats Whirling Blades: it ends 6 blocks on", things(game, "weapons.double")[0].pos, (0.5, 64.0, 6.5), 0.01)

    # Eviscerate: the finishing blow on its target, up to 450% at its factor
    game = with_double()
    prey = game.mob(2.5, 0.5, name="prey")
    prey.health = prey.max_health / 4
    game.cast("eviscerate", test=True)
    T = game.world.tick + 1
    game.tick(count=2)
    check("the double repeats Eviscerate: the health the enemy lost raises its blow (375% at 40%: 150%)", hits_on(game, "prey"), [(T, b * 1500 // 1000)])

    # Blade Flurry: the double stabs along with each stab, and its flurry lands again on
    # release; between the owner's stabs it keeps stabbing on its own at the attack rhythm
    # (every stab, copied or its own, restarts its wait)
    game = with_double(["blade_flurry"])
    game.mob(2.5, 0.5, name="prey")
    cast_tick = game.world.tick
    game.cast("blade_flurry")
    game.tick(count=10)
    released = let_go(game, "blade_flurry")
    game.tick(count=released - game.world.tick + 1)
    starts, tick = [], cast_tick + 1
    while tick < released:
        starts.append(tick)
        tick += max(n["FLURRY_GAP"] - (len(starts) - 1), n["FLURRY_MIN"])
    copies = {start + EVENTS["acies_flurry"][0] for start in starts}
    interval = cooldown_ticks()[game.score("weapons.speed_tier")]
    expected, wait = [], interval  # the repeat hook restarts the wait when the flurry begins
    for sim_tick in range(cast_tick + 1, released + 1):
        if sim_tick == released:
            expected.append((sim_tick, b * (n["FLURRY_FACTOR"] // 2 * len(starts) * D // 1000) // 1000))
        wait = max(wait - 1, 0)
        if wait == 0:
            expected.append((sim_tick, own))
            wait = interval
        if sim_tick in copies:
            expected.append((sim_tick, dstab))
            wait = interval
    check("the double repeats Blade Flurry: it stabs along at 40%, and its flurry lands again at once",
          sorted(hits_on(game, "prey")), sorted(expected))

    # Riposte: an image cannot be hurt: it answers the nearest enemy in reach at once
    game = with_double()
    game.mob(2.5, 0.5, name="prey")
    game.cast("riposte", test=True)
    T = game.world.tick + 1
    game.tick(count=2)
    check("the double repeats Riposte: a critical answer at once, 250% at its factor", hits_on(game, "prey"),
          [(T, b * (n["RIPOSTE_FACTOR"] * D // 1000) // 1000 * CRIT // 1000)])

    # Fan of Knives: its own fan at its target, each knife 80% at its factor
    game = with_double()
    game.mob(0, 5, name="prey")
    game.cast("fan_of_knives", test=True)
    game.tick(count=14)
    fan = b * (n["FAN_FACTOR"] * D // 1000) // 1000
    check("the double repeats Fan of Knives: the knife that meets its target deals 32%",
          [amount for _, amount in hits_on(game, "prey") if amount == fan], [fan])

    # Shadowstep: it appears behind its target; its next stab of its own carries the step
    game = with_double()
    prey = game.mob(2.5, 0.5, name="prey")
    game.cast("shadowstep", test=True)
    T = game.world.tick + 1
    game.tick(count=1)
    gap = math.dist((0.5, 0.5), (-2.0, 1.0))  # from the double to its target
    near("the double repeats Shadowstep: it appears 1.5 blocks behind its target", things(game, "weapons.double")[0].pos,
         (-2.0 + (-2.0 - 0.5) / gap * 1.5, 64.0, 1.0 + (1.0 - 0.5) / gap * 1.5), 0.05)
    interval = cooldown_ticks()[game.score("weapons.speed_tier")]
    game.tick(count=2 * interval + 2)
    check("the double repeats Shadowstep: its next stab deals 150% of its usual, the one after is plain",
          [amount for _, amount in hits_on(game, "prey")][:2], [PLAIN["acies"] * (D * n["SHADOWSTEP_FACTOR"] // 1000) // 1000, own])

    # Umbral Blades: blades of shadow circle the double for 6 s, 30% at its factor
    game = with_double()
    game.mob(1.5, 0.5, name="prey")
    game.cast("umbral_blades", test=True)
    T = game.world.tick + 1
    game.tick(count=25)
    dcut = b * (n["UMBRAL_FACTOR"] * D // 1000) // 1000
    check("the double repeats Umbral Blades: its blades cut 12% twice a second",
          [(tick, amount) for tick, amount in hits_on(game, "prey") if amount == dcut][:3], [(T, dcut), (T + 10, dcut), (T + 20, dcut)])
    blades = [e for e in game.world.entities if "weapons.d_umbral" in e.tags]
    check("the double repeats Umbral Blades: the blades ride the double", [e.vehicle is things(game, "weapons.double")[0] for e in blades], [True])

    # Death Sentence: it marks its target; the mark pays 40% of what was dealt, at its factor
    game = with_double()
    game.mob(2.5, 0.5, name="prey")
    game.cast("death_sentence", test=True)
    T = game.world.tick + 1
    interval = cooldown_ticks()[game.score("weapons.speed_tier")]
    game.tick(count=n["SENTENCE_TICKS"] + 5)
    # the double stabs its marked target on its own until its 6 s are over (it dies before
    # the 8 s of the mark); each stab feeds the mark while the mark is on
    over = min(L + n["DOUBLE_TICKS"], T + n["SENTENCE_TICKS"] - 2)
    stabs = len(range(T + interval - 1, over + 1, interval))
    sentence = (stabs * own) * n["SENTENCE_SHARE"] // 1000 * D // 1000
    check("the double repeats Death Sentence: when its mark ends, the enemy takes 40% of what was dealt meanwhile, at its factor",
          (T + n["SENTENCE_TICKS"] - 1, sentence) in hits_on(game, "prey"), True)

    # Killing Spree: it blinks from enemy to enemy within 8 blocks of it, 100% at its factor
    game = with_double()
    first = game.mob(2.5, 0.5, name="first")
    second = game.mob(2.5, 2.5, name="second")
    move_to(game, 0, -9)  # the owner is out of their own spree's reach: only the double's runs
    game.cast("killing_spree", test=True)
    T = game.world.tick + 1
    game.tick(count=n["SPREE_TICKS"] + 2)
    one, two = hits_on(game, "first"), hits_on(game, "second")
    check("the double repeats Killing Spree: ten stabs of 40%, from enemy to enemy, never twice in a row",
          ([entry for entry in one + two if entry[1] != dstab], len(one), len(two), sorted(one + two)[:1]),
          ([], 5, 5, [(T, dstab)]))
    double = things(game, "weapons.double")[0]
    check("the double repeats Killing Spree: it blinked to its enemies", min(math.dist(double.pos, first.pos), math.dist(double.pos, second.pos)) < 2.0, True)

    # Nightfall: its own dark falls where it stands, next to the owner's
    game = with_double()
    prey = game.mob(2.5, 0.5, name="prey")
    move_to(game, 0, -12)
    game.cast("nightfall", test=True)
    game.tick(count=1)
    darks = [e for e in game.world.entities if "weapons.night" in e.tags]
    check("the double repeats Nightfall: its own dark falls where it stands", [e.pos for e in darks], [(0.5, 64.0, 0.5)])
    game.tick(count=3)
    check("the double repeats Nightfall: the enemies in its dark are marked by its owner's night", (game.score("weapons.a.night", prey) or 0) >= 1, True)
    game.tick(count=EVENTS["acies_nightfall"][0] + 2)
    check("the double repeats Nightfall: the owner's own dark still falls at the owner", len([e for e in game.world.entities if "weapons.night" in e.tags]), 2)


# =============================================================== Shadow Double: its weapon display
def image_displays(game, image):
    """The weapon displays of an image (weapons:move/image/*): the ones scored with its number."""
    mine = game.world.score(image, "weapons.t.a")
    return [e for e in game.world.entities if e.type == "minecraft:item_display" and "weapons.image.display" in e.tags
            and game.world.score(e, "weapons.image") == mine]


def shadow_double_display():
    """A move of the double is shown as a player's: an item display of its own at its eyes,
    holding its weapon, through the poses of the animation at their ticks, the weapon hidden
    in its hand meanwhile; and an effect that rides the double stays riding for its whole
    life (a /tp in the game makes a passenger get off: a riding effect turns with /rotate)."""
    n = numbers("acies")
    anim = ANIMATIONS["acies_stab"]

    # a stab of its own: the display through the whole animation and its linger, then gone
    game = with_double()
    double = things(game, "weapons.double")[0]
    check("the double between moves: no weapon display, its weapon shown in its hand",
          (image_displays(game, double), "minecraft:custom_model_data" in double.items[double.slot("weapon.mainhand")]["components"]), ([], False))
    prey = game.mob(2.5, 0.5, name="prey")  # in the double's reach: it stabs on the next tick
    seen = []

    def watch():
        found = image_displays(game, double)
        hand = double.items[double.slot("weapon.mainhand")]["components"]
        if not found:
            seen.append((0, None, None, None, "minecraft:custom_model_data" in hand))
            return
        box = found[0].nbt.getCompoundOrEmpty("transformation")
        translation = tuple(round(float(box.getListOrEmpty("translation").getFloatOr(axis, 0.0)), 4) for axis in range(3))
        at_eyes = tuple(round(a - b, 3) for a, b in zip(found[0].pos, double.pos))
        seen.append((len(found), translation, at_eyes, found[0].rot == double.rot, "minecraft:custom_model_data" in hand))

    game.tick()
    watch()
    held = double.items[double.slot("weapon.mainhand")]
    shown_item = image_displays(game, double)[0].items.get("contents")
    check("the display holds a copy of the double's weapon",
          (shown_item["id"], str(shown_item["components"].get("minecraft:item_model"))),
          (held["id"], str(held["components"].get("minecraft:item_model"))))
    game.world.entities.remove(prey)
    for _ in range(anim.end + LINGER_TICKS + 1):
        game.tick()
        watch()
    expected = []
    for display_tick in range(anim.end + LINGER_TICKS + 2):
        if display_tick < anim.end + LINGER_TICKS:
            pose = [step for step in anim.steps() if step.tick <= display_tick][-1]
            translation = tuple(round(float(value), 4) for value in pose.nbt["transformation"]["translation"])
            expected.append((1, translation, (0.0, round(double.eye, 3), 0.0), True, True))
        else:
            expected.append((0, None, None, None, False))
    check("a stab of the double: one display at its eyes, turned as it is, through the poses of the stab at their ticks, "
          "the weapon hidden in its hand; for the length of the animation and the linger of a player's display, then gone and the weapon shown",
          seen, expected)

    # the double goes (replaced): its display goes with it on that very tick
    game = with_double()
    double = things(game, "weapons.double")[0]
    prey = game.mob(2.5, 0.5, name="prey")
    game.tick()
    game.world.entities.remove(prey)
    check("a display is out while the stab plays", len(image_displays(game, double)), 1)
    game.cast("shadow_double")
    game.tick(count=L)  # the new double is left on the second tick of the cast's move
    check("the double goes, replaced: its display goes with it on that very tick", image_displays(game, double), [])

    # an effect that rides the double is still riding on the last tick of its life
    game = with_double()
    double = things(game, "weapons.double")[0]
    game.cast("umbral_blades", test=True)
    game.tick()
    blades = [e for e in game.world.entities if "weapons.d_umbral" in e.tags]
    check("the blades of shadow ride the double", [b.vehicle is double for b in blades], [True])
    first_yaw = blades[0].rot[0]
    game.tick()
    turned_once = (blades[0].rot[0] - first_yaw) % 360
    game.tick()
    turned_twice = (blades[0].rot[0] - first_yaw) % 360
    check("they turn the same way every tick without getting off",
          (turned_once > 0, round(turned_twice - 2 * turned_once, 6), blades[0].vehicle is double), (True, 0.0, True))
    # the double goes before the blades' own life (as long as its) is over: their last tick
    # is the double's last tick. They ride it through every one of them, the last one too
    # (before the fix the /tp of their spin made them get off on their first)
    UMBRAL_LIFE = int(n["UMBRAL_TICKS"])
    ticks_ridden = 3
    while things(game, "weapons.double") and blades[0].alive and blades[0].vehicle is double and ticks_ridden < UMBRAL_LIFE + 5:
        game.tick()
        ticks_ridden += 1
    check("they are still riding the double on the last tick of their life (the double's own last)",
          (things(game, "weapons.double"), blades[0].alive, blades[0].vehicle is double, ticks_ridden > UMBRAL_LIFE // 2),
          ([], True, True, True))
    game.tick()
    check("and they go right after it, none left behind", [e for e in game.world.entities if "weapons.d_umbral" in e.tags], [])


# =============================================================== Shadow Double: where it aims
def game_eye(kind):
    """The eye height of an entity, read from the game's own entity dimensions: where a look
    of that entity goes from (Entity.lookAt with the anchor eyes)."""
    from game import jvm
    jvm.start()
    from net.minecraft.core.registries import BuiltInRegistries
    from net.minecraft.resources import Identifier
    dims = BuiltInRegistries.ENTITY_TYPE.getValue(Identifier.fromNamespaceAndPath("minecraft", kind)).getDimensions()
    for field in dims.getClass().getDeclaredFields():
        field.setAccessible(True)
        if str(field.getName()) == "eyeHeight":
            return round(float(field.get(dims)), 4)
    raise AssertionError(f"the {kind}'s dimensions declare no eye height")


def eye_look(game, from_pos, from_eye, to_entity):
    """(yaw, pitch) of a look from the eyes at a spot to an entity's eyes: how a player
    standing there and looking at that entity is turned."""
    origin = (from_pos[0], from_pos[1] + from_eye, from_pos[2])
    return game.world.look(origin, (to_entity.pos[0], to_entity.pos[1] + to_entity.eye, to_entity.pos[2]))


def move_aim(move_name, tick):
    """The aim a weapon display is turned by from its player's view at a tick of a move, as
    the image functions apply it (weapons:move/image/run/<move>, written from the same spans)."""
    for move in MOVES:
        if move.name != move_name:
            continue
        yaw, pitch = 0.0, 0.0
        for span in move.frames.aims():
            if span.first <= tick <= span.last:
                yaw, pitch = span.yaw, span.pitch
        return (yaw, pitch)
    raise AssertionError(f"no move named {move_name}")


def image_aim(game, image):
    """The aim the image's display was last turned by: the move the image is in, at the tick
    its last pass applied (weapons:move/image/pass raises weapons.move_t after it)."""
    playing = game.world.score(image, "weapons.move")
    for move in MOVES:
        if move_id(move.name) == playing:
            return move_aim(move.name, (game.world.score(image, "weapons.move_t") or 1) - 1)
    raise AssertionError(f"the image is in no move ({playing})")


def wrap(yaw):
    return (yaw + 180.0) % 360.0 - 180.0


def aimed_cast(key, ahead, raise_prey=0.0, ticks=1):
    """A double at (0.5, 64, 0.5) repeating one cast, the enemy `ahead` blocks in front of it
    (raised or lowered by `raise_prey`), the owner 12 blocks behind looking away, the double's
    own stabs held back so only the repeat turns it, for `ticks` ticks (a flurry runs until
    its first stab has landed). An enemy out of the double's own reach would make it walk
    after it between two ticks, turned level: its dash, which keeps its look, holds it still
    for the test where no gate of the repeat itself does."""
    held = key == "blade_flurry"
    game = with_double(["blade_flurry"] if held else [])
    double = things(game, "weapons.double")[0]
    prey = game.mob(0, ahead, name="prey")
    if raise_prey:
        prey.pos = (prey.pos[0], prey.pos[1] + raise_prey, prey.pos[2])
    move_to(game, 0, -12, yaw=180.0)
    game.world.set_score(double, "weapons.a.image_wait", 999)
    if held:
        game.cast(key)
    else:
        game.cast(key, test=True)
    if not held and math.hypot(ahead, raise_prey) > numbers("acies")["DOUBLE_REACH"] and key not in ("whirling_blades", "killing_spree", "shadowstep"):
        game.world.set_score(double, "weapons.a.double_dash", 999)
    for _ in range(EVENTS["acies_flurry"][0] + 2 if held else ticks):
        game.tick()
        game.world.set_score(double, "weapons.a.image_wait", 999)
    return game, double, prey


def effect_pitches(game, caster, prey):
    """(sprite, kind, pitch) of every effect display made at the caster or on who it fights,
    gone or not (an effect keeps the turn it was made with unless its own animation turns it)."""
    found = set()
    for made, at in effects_made(game):
        if made.vehicle is caster or made.vehicle is prey or math.dist(at, caster.pos) <= 8.0:
            (name, kind, _), _ = effect_signature(made)
            found.add((name, kind, round(made.rot[1], 1)))
    return found


def shadow_double_aims():
    """The double repeats an ability turned as a player who looks at that enemy would be:
    the look goes from its eyes to the target's eyes (tp ... facing anchored at the eyes;
    without the anchor the game measures the look from the feet, Entity.lookAt with the
    source anchor, and everything the double shows aims up). Its weapon display takes that
    look plus the aim of the move, as a player's own takes the player's look; an effect
    that takes the turn of who makes it takes that look too, and one a player's cast makes
    level (the spin, the blades, the stance) is level on the double, and stays level."""
    # the expected pitch is worked out from the game's own eye heights: the model stands
    # as the game does
    check("aims: the model's mannequin and zombie have the game's eye heights",
          (round(game_eye("mannequin"), 3), round(game_eye("zombie"), 3)), (1.62, 1.74))

    for key in ("puncture", "whirling_blades", "eviscerate", "riposte", "fan_of_knives", "shadowstep", "umbral_blades", "death_sentence", "killing_spree", "nightfall", "blade_flurry"):
        for ahead in (2, 4):
            if key == "blade_flurry" and ahead == 4:
                continue  # the flurry's own reach is shorter: the fallback is checked below
            # the spree blinks and stabs, and the riposte answers, inside the first tick:
            # their display is placed on the second
            game, double, prey = aimed_cast(key, ahead, ticks=2 if key in ("killing_spree", "riposte") else 1)
            # the double teleports behind its target for these: the look goes from where it lands
            spot = double.pos if key in ("shadowstep", "killing_spree") else (0.5, 64.0, 0.5)
            wanted = eye_look(game, spot, double.eye, prey)
            near(f"aims {key} at {ahead} blocks: the double looks at its target as a player would, from its eyes", double.rot, wanted, 0.02)
            if key == "shadowstep":
                continue  # the step shows no move of its own: nothing but the turn
            shown_displays = image_displays(game, double)
            check(f"aims {key} at {ahead} blocks: a weapon display is out", len(shown_displays), 1)
            if shown_displays:
                aim = image_aim(game, double)
                near(f"aims {key} at {ahead} blocks: its weapon display has the pitch a player's would have (the look from the eyes plus the aim of the move)",
                     shown_displays[0].rot, (wrap(wanted[0] + aim[0]), wanted[1] + aim[1]), 0.1)

    # with nobody near, the double stabs along the flurry the way its owner looks (the
    # rotation of a rotate is read in the context of the command: the owner's own)
    game = with_double(["blade_flurry"])
    double = things(game, "weapons.double")[0]
    move_to(game, 0, -12, yaw=180.0)
    game.world.set_score(double, "weapons.a.image_wait", 999)
    game.cast("blade_flurry")
    for _ in range(EVENTS["acies_flurry"][0] + 2):
        game.tick()
        game.world.set_score(double, "weapons.a.image_wait", 999)
    near("aims blade_flurry with nobody near: the double stabs the way its owner looks", double.rot, (-180.0, 0.0), 0.02)

    # the look follows an enemy higher and one lower than the double, as a player's would
    for label, raised in (("higher", 2.0), ("lower", -2.0)):
        game, double, prey = aimed_cast("puncture", 3, raise_prey=raised)
        wanted = eye_look(game, (0.5, 64.0, 0.5), double.eye, prey)
        near(f"aims at an enemy {label} than the double: the look follows, from the eyes", double.rot, wanted, 0.02)

    # the double's weapon display through a whole move, tick by tick: the look plus the aim
    # of each tick, as a player's own display takes the player's look through the poses
    game, double, prey = aimed_cast("puncture", 2)
    wanted = eye_look(game, (0.5, 64.0, 0.5), double.eye, prey)
    seen, said = [], []
    for display_tick in range(ANIMATIONS["acies_puncture"].end + 1):
        found = image_displays(game, double)
        if found:
            seen.append((round(found[0].rot[0], 2), round(found[0].rot[1], 2)))
            aim = move_aim("acies_puncture", display_tick)
            said.append((round(wrap(wanted[0] + aim[0]), 2), round(wanted[1] + aim[1], 2)))
        game.tick()
        game.world.set_score(double, "weapons.a.image_wait", 999)
    check("aims puncture, tick by tick: the display is out through the whole animation", len(seen), ANIMATIONS["acies_puncture"].end + 1)
    check("aims puncture, tick by tick: the display holds the look from the eyes plus the aim of the move through the whole animation", seen, said)

    # the beams made at the double go the way it looks, as the player's own go the way the
    # player looks: the thrust of Puncture, the needle of the flurry
    for key, beam in (("puncture", "thrust"), ("blade_flurry", "thrust")):
        game, double, prey = aimed_cast(key, 2)
        wanted = eye_look(game, (0.5, 64.0, 0.5), double.eye, prey)
        found = [pitch for name, kind, pitch in effect_pitches(game, double, prey) if name == beam and kind == "beam"]
        check(f"aims {key}: the {beam} beam of the double goes the way it looks ({round(wanted[1], 1)} degrees), not up from the feet",
              found, [round(wanted[1], 1)])

    # what a player's own cast makes level is level on the double too, and stays level: the
    # blades of Umbral Blades ride it level while they turn
    for ahead in (2, 4):
        game, double, prey = aimed_cast("umbral_blades", ahead)
        blades = [e for e in game.world.entities if "weapons.d_umbral" in e.tags]
        check(f"aims umbral blades at {ahead} blocks: the blades ride the double", [e.vehicle is double for e in blades], [True])
        turning = []
        last_yaw = blades[0].rot[0]
        for _ in range(6):
            game.tick()
            game.world.set_score(double, "weapons.a.image_wait", 999)
            turned = round((blades[0].rot[0] - last_yaw) % 360.0, 2)
            last_yaw = blades[0].rot[0]
            turning.append((turned > 0.0, round(blades[0].rot[1], 2), blades[0].vehicle is double))
        check(f"aims umbral blades at {ahead} blocks: they turn and stay level through every tick", turning, [(True, 0.0, True)] * 6)

    # the spin of Whirling Blades is level on the double, as on the player, while the double
    # keeps its look through the dash
    game, double, prey = aimed_cast("whirling_blades", 4)
    wanted = eye_look(game, (0.5, 64.0, 0.5), double.eye, prey)
    spins = [e.rot[1] for e, at in effects_made(game) if effect_signature(e)[0][0] == "spin" and math.dist(at, (0.5, 64.0, 0.5)) <= 8.0]
    check("aims whirling blades: the spin that rides the double is level", spins, [0.0])
    game.tick(count=2)
    near("aims whirling blades: the double keeps the look of a player through its dash", (double.rot[1],), (wanted[1],), 0.02)


# =============================================================== Shadow Double: what is seen
def shown_as_player(label, key, enemy_offset, perch, extra=()):
    """One ability cast with a double out: what the double shows is what the player's own
    cast shows. The reference is the player casting alone with an enemy at `enemy_offset`
    from them; the double's run has the enemy at the same offset from the double and the
    owner 12 blocks away, looking away. Every display the double makes must be one of the
    player's (sprite without the palette suffix, kind, size) in the shadow palette, at the
    double; one that rides the double sits lower by the mannequin's perch, so the picture is
    at the same height of the body."""
    held = key == "blade_flurry"
    nodes = list(extra) + (["blade_flurry"] if held else [])

    # the player's own cast, alone: the list to match
    ref = play("acies", key, nodes)
    prey = ref.mob(*enemy_offset, name="prey") if enemy_offset else None
    since = ref.world.tick + 1
    if held:
        ref.cast(key)
        ref.tick(count=10)
        released = let_go(ref, key)
        ref.tick(count=released - ref.world.tick + 1)
    else:
        ref.cast(key, test=True)
        ref.tick(count=20)
        if key == "riposte" and prey is not None:
            # the model has no minds: the hit the parry answers is asked for by hand
            ref.hurt(prey)
            ref.tick(count=2)
    wanted = {}
    for made, at in effects_made(ref, since):
        signature, (translation, palette, vehicle) = effect_signature(made)
        wanted[signature] = (translation, vehicle)

    # the same cast with the double out, the enemy at the same offset from the double
    game = with_double(nodes)
    double = things(game, "weapons.double")[0]
    spot = double.pos
    prey = game.mob(*enemy_offset, name="prey") if enemy_offset else None
    move_to(game, 0, -12, yaw=180.0)
    since = game.world.tick + 1
    if held:
        game.cast(key)
        game.tick(count=1)
        game.world.set_score(double, "weapons.a.image_wait", 999)
        for _ in range(9):
            game.tick(count=1)
            # the copied stabs restart the double's own wait: kept long every tick, so only
            # the flurry's own needles are counted, never a stab of its own fighting
            game.world.set_score(double, "weapons.a.image_wait", 999)
        released = let_go(game, key)
        for _ in range(released - game.world.tick + 1):
            game.tick(count=1)
            game.world.set_score(double, "weapons.a.image_wait", 999)
    else:
        game.cast(key, test=True)
        game.tick(count=1)
        # the double's own stabs wait, so only the repeat's displays are counted
        game.world.set_score(double, "weapons.a.image_wait", 999)
        game.tick(count=19)
    shown = {}
    for made, at in effects_made(game, since):
        if made.vehicle is double or (made.vehicle is not None and made.vehicle is prey) or math.dist(at, spot) <= 8.0:
            signature, (translation, palette, vehicle) = effect_signature(made)
            check(f"{label}: every display of the double is in the shadow palette ({signature[0]})", palette, "shadow")
            shown[signature] = (translation, vehicle)
    check(f"{label}: the double shows the player's own displays (sprite, kind, size)", sorted(shown), sorted(wanted))
    for signature in shown:
        if signature not in wanted:
            continue
        translation, vehicle = shown[signature]
        ref_translation, ref_vehicle = wanted[signature]
        if vehicle is double:
            near(f"{label}: {signature[0]} rides the double at the height it has on the player", translation,
                 (ref_translation[0], ref_translation[1] - perch, ref_translation[2]), 0.01)
        elif vehicle is None or ref_vehicle is None:
            check(f"{label}: {signature[0]} sits as on the player", translation, ref_translation)
        # both riding an enemy (an icon): each icon name has a place of its own over it
    if not enemy_offset:
        check(f"{label}: with no enemy near, its hits find nothing", [hit for hit in named(game.hits()) if hit[2] > 0], [])
    return game


def shadow_double_seen():
    # with an enemy next to the double (a), and with no enemy within 20 blocks (b)
    perch = mannequin_perch()
    check("the double's displays: DOUBLE_RIDE in the ability file is the mannequin's passenger attachment height",
          numbers("acies")["DOUBLE_RIDE"], perch)
    hitting = {"puncture", "whirling_blades", "eviscerate", "riposte", "blade_flurry", "fan_of_knives", "umbral_blades", "killing_spree"}
    for key in ("puncture", "whirling_blades", "eviscerate", "blade_flurry", "riposte", "fan_of_knives", "shadowstep", "umbral_blades", "death_sentence", "killing_spree", "nightfall"):
        game = shown_as_player(f"seen (a) {key}", key, (0, 1.5), perch)
        if key in hitting:
            check(f"seen (a) {key}: with an enemy next to the double its hits land", len([hit for hit in named(game.hits()) if hit[1] == "prey" and hit[2] > 0]) >= 1, True)
        shown_as_player(f"seen (b) {key}", key, None, perch)

    # Shadow Double itself: cast again it replaces the double; the smoke of the one that
    # goes is the same puff the player's own cast shows
    for label, offset in (("seen (a) shadow double", (0, 1.5)), ("seen (b) shadow double", None)):
        ref = play("acies", "shadow_double")
        since = ref.world.tick + 1
        ref.cast("shadow_double")
        ref.tick(count=L + 2)
        wanted = sorted(effect_signature(made)[0] for made, _ in effects_made(ref, since))
        game = with_double()
        spot = things(game, "weapons.double")[0].pos
        if offset:
            game.mob(*offset, name="prey")
        move_to(game, 0, -12, yaw=180.0)
        since = game.world.tick + 1
        game.cast("shadow_double")
        game.tick(count=L + 2)
        shown = sorted(effect_signature(made)[0] for made, at in effects_made(game, since) if math.dist(at, spot) <= 8.0)
        check(f"{label}: the old double goes with the player's own puff, no repeat", shown, wanted)
        doubles = things(game, "weapons.double")
        check(f"{label}: the new double replaces it, at the player", ([len(doubles)], [math.dist(doubles[0].pos, game.player.pos) < 1.0]), ([1], [True]))


CASES = [lurker, echo_of_night, one_by_one, dark_pool, unseen, shadow_double_fights, shadow_double_repeats, shadow_double_display, shadow_double_aims, shadow_double_seen]
