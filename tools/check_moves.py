"""What the attacks of the pack do, played on the model world (tools/game/world.py) without
opening the game: each case holds the attack button as a player would, tick by tick, and
compares what happened (the moves started, who was hit, when and for how much, where the
player and the display are, whether the held weapon is hidden) with what docs/combat and the
texts of the moveset nodes say.

    uv run --project <beet monorepo> --with jpype1 python tools/check_moves.py     (or check.bat)

Run it after a build. What is expected is worked out here from the rules, never copied from a
run: the damage factors and areas come from the node texts; the ticks of a move's hits and the
charge times are read from landryl/moves.py, so tuning them does not break a case.
The weapons deal 1000 per damage type with no critical hits (Game), so a hit is the plain hit
of the weapon (PLAIN) times the factors of the move.
"""
import math
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from game.player import Game, give  # noqa: E402
from game.report import check, near, run  # noqa: E402

from landryl.combat import PROJECTILE_LIFE, PROJECTILE_STEP, PROJECTILE_STEPS, cooldown_ticks  # noqa: E402
from landryl.hold import HOLD  # noqa: E402
from landryl.moves import CHARGE_TICKS, COMBO_IDLE_TICKS, LEAD_TICKS, LEAVES, LINGER_TICKS, MOVES, TRAIL_JOIN, TRAIL_START  # noqa: E402
from landryl.weapon import UID_BASE  # noqa: E402

EVENTS = {move.name: [tick for tick, _ in move.events if tick is not None] for move in MOVES}  # ticks of a move's hits
END = {move.name: move.frames.end for move in MOVES}
EYES = (0.5, 65.62, 0.5)  # of the player of a Game
FLY = PROJECTILE_STEP * PROJECTILE_STEPS  # blocks a projectile flies in a tick


def named(hits):
    return [(tick, entity.name, amount) for tick, entity, amount in hits]


def polar(game, degrees_right, distance):
    """An enemy at an angle from the view line."""
    return game.mob(distance * math.sin(math.radians(degrees_right)), distance * math.cos(math.radians(degrees_right)), name=f"{degrees_right}deg")


def cooldown(game):
    return cooldown_ticks()[game.score("weapons.speed_tier")]


def flight_ticks(distance):
    """Ticks a projectile shot from the eyes needs to touch an enemy standing `distance` blocks
    ahead: it starts 0.3 blocks ahead, checks the block around it every PROJECTILE_STEP blocks,
    and the enemy is 0.6 wide."""
    steps = math.ceil((distance - 0.3 - 0.5 - 0.3) / PROJECTILE_STEP)
    return math.ceil(steps / PROJECTILE_STEPS)


def plain_hit(weapon):
    game = Game(weapon)
    target = game.mob(0, 2)
    game.tick(hold=True)
    game.tick(count=30)
    return game.hits(target)[0][2]


PLAIN = {weapon: plain_hit(weapon) for weapon in ("test_acies", "test_gladius", "test_gravis", "test_hasta", "test_telum", "false_orb_of_dominance")}


# =============================================================== Acies
def acies():
    weapon, b = "test_acies", PLAIN["test_acies"]
    stab = EVENTS["acies_stab"][0]

    game = Game(weapon)
    cd = cooldown(game)
    game.mob(0, 2, name="front"), game.mob(2, 2, name="side")
    game.tick(hold=True, count=4 * cd + 1)
    check("acies: a stab each time the cooldown ends, the hands in turn", game.moves(), [(1 + n * cd, ("acies_stab", "acies_stab_left")[n % 2]) for n in range(5)])
    check("acies: hidden in the hand while the display shows the weapon", (game.hidden(), len(game.displays())), (True, 1))
    game.tick(count=30)
    check("acies: a stab hits the first enemy on the view line, nobody beside it", named(game.hits()), [(1 + n * cd + stab, "front", b) for n in range(5)])
    check("acies: afterwards the weapon is shown again and the display is gone", (game.hidden(), len(game.displays())), (False, 0))
    removed = [tick for tick, what, entity, _ in game.world.log if what == "kill" and entity.type == "minecraft:item_display" and "weapons.display" in entity.tags]
    check("acies: the display stays LINGER_TICKS after the last move", removed[-1], 1 + 4 * cd + END["acies_stab"] + LINGER_TICKS)

    game = Game(weapon, nodes=["twin_fangs"])
    game.mob(0, 2, name="front")
    game.tick(hold=True, count=3 * cd + 1)
    game.tick(count=20)
    check("twin fangs: every third stab strikes twice", (game.moves(), named(game.hits())),
          ([(1, "acies_stab"), (1 + cd, "acies_stab_left"), (1 + 2 * cd, "acies_twin"), (1 + 3 * cd, "acies_stab_left")],
           [(1 + stab, "front", b), (1 + cd + stab, "front", b), *[(1 + 2 * cd + tick, "front", b) for tick in EVENTS["acies_twin"]], (1 + 3 * cd + stab, "front", b)]))

    for label, health, factor in (("at full health: 250%", 1000000.0, 2500), ("below half health: 250% and a critical hit (x1.5)", 400000.0, 3750)):
        game = Game(weapon, nodes=["coup_de_grace"])
        game.mob(0, 2, name="front").health = health
        game.player.sneaking = True
        game.tick(hold=True, count=2 * cd + 1)
        game.tick(count=20)
        check(f"coup de grace, enemy {label}, twice the cooldown", (game.moves(), named(game.hits())),
              ([(1, "acies_coup"), (1 + 2 * cd, "acies_coup")], [(1 + n * 2 * cd + EVENTS["acies_coup"][0], "front", b * factor // 1000) for n in range(2)]))
    game = Game(weapon)
    game.player.sneaking = True
    game.tick(hold=True, count=cd + 1)
    check("coup de grace not bought: sneaking changes nothing", game.moves(), [(1, "acies_stab"), (1 + cd, "acies_stab_left")])

    game = Game(weapon, nodes=["finishing_flourish"])
    game.mob(0, 2, name="front"), polar(game, 30, 2.5)
    game.tick(hold=True, count=5 * cd + 1)
    game.tick(count=20)
    flourish = 1 + 3 * cd + EVENTS["acies_flourish"][0]
    check("finishing flourish: the fourth stab in a row on one enemy is a slash at everything in front", (game.moves(), named(game.hits())),
          ([(1, "acies_stab"), (1 + cd, "acies_stab_left"), (1 + 2 * cd, "acies_stab"), (1 + 3 * cd, "acies_flourish"), (1 + 4 * cd, "acies_stab"), (1 + 5 * cd, "acies_stab_left")],
           [*[(1 + n * cd + stab, "front", b) for n in range(3)], (flourish, "front", b), (flourish, "30deg", b), *[(1 + n * cd + stab, "front", b) for n in (4, 5)]]))

    game = Game(weapon, nodes=["slide_cut"])
    game.mob(0, 2, name="front")
    game.player.sprinting = True
    game.tick(hold=True, count=1 + EVENTS["acies_slide"][0])
    check("slide cut: sprinting with an enemy in reach", (game.moves(), named(game.hits())), ([(1, "acies_slide")], [(1 + EVENTS["acies_slide"][0], "front", b)]))
    near("slide cut: the player is behind the enemy, turned to it, looking level", (*game.player.pos, abs(game.player.rot[0]), game.player.rot[1]), (0.5, 64.0, 4.0, 180.0, -4.6), 0.1)
    game = Game(weapon, nodes=["slide_cut"])
    game.player.sprinting = True
    game.tick(hold=True, count=2)
    check("slide cut with nobody in reach: a stab, the player stays", (game.moves(), game.player.pos), ([(1, "acies_stab")], (0.5, 64.0, 0.5)))

    # a fence between the player and the enemy: the eyes see over it, but no body could go
    # through it (weapons:move/way): the player stays, and the cut lands from here
    game = Game(weapon, nodes=["slide_cut"])
    game.mob(0, 2, name="front")
    for fence_x in range(-2, 3):
        game.world.blocks[(fence_x, 64, 1)] = "minecraft:oak_fence"
    game.player.sprinting = True
    game.tick(hold=True, count=1 + EVENTS["acies_slide"][0])
    check("slide cut: a fence between keeps the player here; the cut still lands",
          (game.player.pos, named(game.hits())), ((0.5, 64.0, 0.5), [(1 + EVENTS["acies_slide"][0], "front", b)]))

    game = Game(weapon, nodes=["vanishing_strike"])
    game.mob(0, 2, name="front")
    game.tick(hold=True, count=3 * cd + 1)
    near("vanishing strike: after three stabs on an enemy the next starts behind it", (*game.player.pos, abs(game.player.rot[0])), (0.5, 64.0, 4.0, 180.0))
    game.tick(count=20)
    check("vanishing strike: the stab from behind lands", (game.moves()[-1], named(game.hits())[-1]), ((1 + 3 * cd, "acies_stab"), (1 + 3 * cd + stab, "front", b)))

    # a wall two blocks high right behind the enemy: no free way for a body to the spot past
    # it (weapons:move/way): the player stays, and the fourth stab is a plain one from here
    game = Game(weapon, nodes=["vanishing_strike"])
    game.mob(0, 2, name="front")
    for wall_x in range(-2, 3):
        for wall_y in (64, 65):
            game.world.solid.add((wall_x, wall_y, 4))
    game.tick(hold=True, count=3 * cd + 1)
    game.tick(count=20)
    check("vanishing strike: a wall right behind the enemy keeps the player here, the stab a plain one",
          (game.player.pos, named(game.hits())[-1]), ((0.5, 64.0, 0.5), (1 + 3 * cd + stab, "front", b)))

    for nodes, wanted in (([], []), (["long_shadow"], [(1 + stab, "far", b)])):
        game = Game(weapon, nodes=nodes)
        game.mob(0, 4.5, name="far")
        game.tick(hold=True)
        game.tick(count=10)
        check(f"long shadow {'bought: 5 blocks' if nodes else 'not bought: 3 blocks'}, an enemy 4.5 blocks away", named(game.hits()), wanted)

    game = Game(weapon, nodes=["finishing_flourish", "vanishing_strike"])
    game.mob(0, 2, name="front")
    game.tick(hold=True, count=3 * cd + 1)
    game.tick(count=10)
    check("finishing flourish with vanishing strike: behind the enemy, then the slash",
          (game.moves()[-1], named(game.hits())[-1], round(game.player.pos[2], 2)), ((1 + 3 * cd, "acies_flourish"), (flourish, "front", b), 4.0))

    game = Game(weapon, nodes=["twin_fangs"])
    game.mob(0, 2)
    game.tick(hold=True, count=cd + 1)
    game.tick(count=COMBO_IDLE_TICKS + 10)
    game.tick(hold=True, count=cd + 1)
    check("the attacks in a row start again after COMBO_IDLE_TICKS without attacking", [name for _, name in game.moves()], ["acies_stab", "acies_stab_left"] * 2)


# =============================================================== Gladius
def gladius():
    weapon, b = "test_gladius", PLAIN["test_gladius"]
    sweep = EVENTS["gladius_sweep"][0]

    game = Game(weapon)
    cd = cooldown(game)
    game.mob(0, 2.5, name="front"), polar(game, 30, 2.5), game.mob(0, -2, name="behind"), polar(game, 75, 2.5)
    game.tick(hold=True, count=2 * cd + 1)
    game.tick(count=20)
    check("gladius: a sweep each time the cooldown ends, from one side then the other", game.moves(), [(1, "gladius_sweep"), (1 + cd, "gladius_sweep_left"), (1 + 2 * cd, "gladius_sweep")])
    check("gladius: a sweep hits the 90 degrees ahead, 3 blocks", named(game.hits()), [(1 + n * cd + sweep, name, b) for n in range(3) for name in ("front", "30deg")])

    game = Game(weapon, nodes=["wide_arc"])
    game.mob(0, 2.5, name="front"), polar(game, 75, 2.5), game.mob(0, -2, name="behind")
    game.tick(hold=True, count=cd + 1)
    game.tick(count=20)
    check("wide arc: 150 degrees", (game.moves(), named(game.hits())),
          ([(1, "gladius_wide"), (1 + cd, "gladius_wide_left")], [(1 + n * cd + EVENTS["gladius_wide"][0], name, b) for n in range(2) for name in ("front", "75deg")]))

    game = Game(weapon, nodes=["third_stroke"])
    game.mob(0, 2.5, name="front"), game.mob(0, 4.5, name="far"), polar(game, 30, 2.5)
    game.tick(hold=True, count=2 * cd + 1)
    game.tick(count=20)
    thrust = 1 + 2 * cd + EVENTS["gladius_thrust"][0]
    check("third stroke: every third sweep is a thrust, 5 blocks long, 150%", (game.moves(), named(game.hits())[4:]),
          ([(1, "gladius_sweep"), (1 + cd, "gladius_sweep_left"), (1 + 2 * cd, "gladius_thrust")], [(thrust, "front", b * 3 // 2), (thrust, "far", b * 3 // 2)]))

    game = Game(weapon, nodes=["crusader_strike"])
    game.mob(0, 2.5, name="front")
    game.world.set_score(game.player, "weapons.hp", 50)
    game.tick(hold=True, count=3 * cd + 1)
    game.tick(count=20)
    check("crusader strike: every fourth sweep deals 180% and heals 4% of the max health (100)", (game.moves()[-1], named(game.hits())[-1], game.score("weapons.hp")),
          ((1 + 3 * cd, "gladius_blow"), (1 + 3 * cd + EVENTS["gladius_blow"][0], "front", b * 9 // 5), 54))
    game = Game(weapon, nodes=["crusader_strike"])
    game.world.set_score(game.player, "weapons.hp", 50)
    game.tick(hold=True, count=3 * cd + 1)
    game.tick(count=20)
    check("crusader strike: a blow that hits nothing heals nothing", (game.moves()[-1][1], game.score("weapons.hp")), ("gladius_blow", 50))

    game = Game(weapon, nodes=["guard_stance"])
    front, behind = game.mob(0, 2.5, name="front"), game.mob(0, -2, name="behind")
    game.world.set_score(game.player, "weapons.hp", 100)
    game.player.sneaking = True
    game.tick(hold=True, count=2 * cd)
    check("guard stance: sneaking raises the guard, no sweep", (game.moves(), named(game.hits()), game.score("weapons.guarding") >= 1, game.hidden(), len(game.displays())),
          ([(1, "gladius_guard")], [], True, True, 1))
    check("guard stance: a hit from the front deals 60% less, one from behind all of it", (game.hurt(front), game.hurt(behind), game.score("weapons.guard")), (40, 100, 1))
    game.world.set_score(game.player, "weapons.hit.fall", 1)
    check("guard stance: a fall is not blocked", game.hurt(front), 100)
    game.world.set_score(game.player, "weapons.hit.fall", 0)
    for _ in range(4):
        game.hurt(front, 4)
    check("guard stance: at most three blocked hits count", game.score("weapons.guard"), 3)
    game.player.sneaking = False
    game.tick(hold=True, count=6)
    game.tick(count=10)
    check("guard stance: lowered, the next sweep deals 30% more per blocked hit", (game.moves()[1][1], named(game.hits())[0][1:], game.score("weapons.guard")),
          ("gladius_sweep", ("front", b * 19 // 10), 0))
    check("guard stance: the hit of a player whose guard is down is whole", game.hurt(front), 100)

    game = Game(weapon, nodes=["guard_stance"])
    game.mob(0, 2.5, name="front")
    game.tick(hold=True, count=3)
    game.player.sneaking = True
    game.tick(hold=True, count=sweep + 2)
    check("guard stance: goes up without waiting for the cooldown, once the sweep under way has hit", (game.moves(), named(game.hits())),
          ([(1, "gladius_sweep"), (max(4, sweep + 2), "gladius_guard")], [(1 + sweep, "front", b)]))

    game = Game(weapon, nodes=["aerial_combo"])
    game.mob(0, 2.5, name="front"), game.mob(0, -2, name="behind")
    game.player.on_ground = False
    game.tick(hold=True, count=5)
    check("aerial combo: in mid-air the sword points down and nothing is hit", (game.moves(), named(game.hits())), ([(1, "gladius_dive")], []))
    game.player.on_ground = True
    game.tick(hold=True, count=1)
    game.tick(count=10)
    landed = 6 + EVENTS["gladius_land"][0]
    check("aerial combo: the landing hits all around", (game.moves(), named(game.hits())), ([(1, "gladius_dive"), (6, "gladius_land")], [(landed, "front", b), (landed, "behind", b)]))
    game = Game(weapon)
    game.player.on_ground = False
    game.tick(hold=True, count=2)
    check("aerial combo not bought: a sweep in mid-air", game.moves(), [(1, "gladius_sweep")])
    game = Game(weapon, nodes=["aerial_combo"])
    game.player.on_ground, game.player.flying = False, True
    game.tick(hold=True, count=2)
    check("aerial combo: flying is not falling", game.moves(), [(1, "gladius_sweep")])

    game = Game(weapon, nodes=["flowing_blade"])
    game.mob(0, 5.5, name="ahead"), game.mob(0, 1.5, name="passed")
    positions = []
    for _ in range(3):
        game.tick(hold=True, count=1)
        positions.append(round(game.player.pos[2], 2))
        game.tick(hold=True, count=cd - 1)
    game.tick(count=10)
    spin = 1 + 2 * cd + EVENTS["gladius_spin"][0]
    check("flowing blade: each sweep carries one block forward", positions, [1.5, 2.5, 3.5])
    check("flowing blade: the third in a row is a spin that hits all around", (game.moves(), [hit for hit in named(game.hits()) if hit[0] == spin]),
          ([(1, "gladius_sweep"), (1 + cd, "gladius_sweep_left"), (1 + 2 * cd, "gladius_spin")], [(spin, "ahead", b), (spin, "passed", b)]))

    for ultimate, wanted in ((0, "gladius_thrust"), (1, "gladius_thrust"), (3, "gladius_spin")):
        game = Game(weapon, nodes=["third_stroke", "flowing_blade"], ultimate=ultimate)
        game.tick(hold=True, count=2 * cd + 1)
        check(f"third stroke with flowing blade, ultimate of style {ultimate} in use: the third sweep", game.moves()[-1], (1 + 2 * cd, wanted))


# =============================================================== Gravis
def gravis():
    weapon, b = "test_gravis", PLAIN["test_gravis"]
    swing, full = EVENTS["gravis_swing"][0], CHARGE_TICKS["gravis"]

    game = Game(weapon)
    cd = cooldown(game)
    game.mob(0, 2.5, name="front"), polar(game, 45, 2.5), game.mob(0, 4.5, name="far")
    game.tick(hold=True, count=cd + 1)
    game.tick(count=30)
    check("gravis: a swing each time the cooldown ends, 120 degrees, 3 blocks", (game.moves(), named(game.hits())),
          ([(1, "gravis_swing"), (1 + cd, "gravis_swing")], [(1 + n * cd + swing, name, b) for n in range(2) for name in ("front", "45deg")]))

    game = Game(weapon, nodes=["reckless_swing"])
    game.mob(0, 2.5, name="front"), game.mob(0, 4.5, name="far")
    game.tick(hold=True, count=cd + full + 6)
    game.tick(count=30)
    check("reckless swing: the press swings at once; held on, the next swing winds up for the full charge", game.moves(),
          [(1, "gravis_swing"), (1 + cd, "gravis_charge"), (cd + full, "gravis_swing")])
    check("reckless swing: at the full charge 250% and 5 blocks", named(game.hits()),
          [(1 + swing, "front", b), (cd + full + swing, "front", b * 5 // 2), (cd + full + swing, "far", b * 5 // 2)])

    game = Game(weapon, nodes=["reckless_swing"])
    game.mob(0, 2.5, name="front"), game.mob(0, 4.5, name="far")
    held = cd + 5
    last_use = 1 + (held - 1) // 4 * 4  # the game counts a use every 4 ticks; 4 ticks after the last one the button is known to be up
    released = last_use + 4
    charge = released - cd
    game.tick(hold=True, count=held)
    game.tick(count=40)
    check(f"reckless swing: let go after {charge} of {full} ticks, the swing has that share of the bonus and the plain reach", (game.moves(), named(game.hits())),
          ([(1, "gravis_swing"), (1 + cd, "gravis_charge"), (released, "gravis_swing")], [(1 + swing, "front", b), (released + swing, "front", b * (1000 + charge * 1500 // full) // 1000)]))

    game = Game(weapon, nodes=["reckless_swing"])
    for _ in range(3):
        game.tick(hold=True, count=1)
        game.tick(count=cd + 5)
    check("reckless swing: single presses are plain swings", game.moves(), [(1 + n * (cd + 6), "gravis_swing") for n in range(3)])

    game = Game(weapon, nodes=["backswing"])
    game.mob(0, 2.5, name="front")
    game.tick(hold=True, count=1)
    game.tick(count=30)
    first, second = EVENTS["gravis_swing_back"]
    check("backswing: each swing is followed by a backhand for 40%", (game.moves(), named(game.hits())), ([(1, "gravis_swing_back")], [(1 + first, "front", b), (1 + second, "front", b * 2 // 5)]))

    game = Game(weapon, nodes=["shoulder_check"])
    front = game.mob(0, 4, name="front")
    game.player.sprinting = True
    ram = 1 + EVENTS["gravis_shoulder"][0]
    game.tick(hold=True, count=ram)
    check("shoulder check: sprinting, a charge for 90%", (game.moves(), named(game.hits())), ([(1, "gravis_shoulder")], [(ram, "front", b * 9 // 10)]))
    near("shoulder check: two blocks forward", game.player.pos, (0.5, 64.0, 2.5))
    near("shoulder check: a strong push along the charge (3 levels of Knockback)", game.motion(front), (0.0, 0.3, 1.2))

    game = Game(weapon, nodes=["planted_feet"])
    game.mob(0, 2.5, name="front"), game.mob(0, -2, name="behind")
    game.player.sneaking = True
    slow = cd * 3 // 2
    game.tick(hold=True, count=1 + slow)
    spin = 1 + EVENTS["gravis_spin"][0]
    check("planted feet: sneaking, a full circle at 1.5 times the cooldown", (game.moves(), named(game.hits())),
          ([(1, "gravis_spin"), (1 + slow, "gravis_spin")], [(spin, "front", b), (spin, "behind", b)]))
    planted = ("minecraft:knockback_resistance", "weapons:planted")
    check("planted feet: nothing pushes the player while sneaking", planted in game.player.modifiers, True)
    game.player.sneaking = False
    game.tick()
    check("planted feet: standing up, pushes act again", planted in game.player.modifiers, False)

    game = Game(weapon, nodes=["ground_pound"])
    game.mob(0, 5, name="far"), game.mob(0, -1.5, name="back"), game.mob(2.5, 3, name="aside")
    game.player.rot = (0.0, 30.0)  # the view line meets the ground 2.8 blocks ahead; the point is taken half a block before
    game.tick(hold=True, count=1)
    game.tick(count=10)
    pound = 1 + EVENTS["gravis_pound"][0]
    check("ground pound: 3 blocks around the point looked at, also beyond the reach of a swing", (game.moves(), named(game.hits())),
          ([(1, "gravis_pound")], [(pound, "far", b), (pound, "aside", b)]))

    game = Game(weapon, nodes=["overhead_smash"])
    game.mob(0, 2.5, name="front"), game.mob(0, 3.6, name="far"), polar(game, 45, 2.5)
    game.tick(hold=True, count=2 * cd + 1)
    game.tick(count=10)
    smash = 1 + 2 * cd + EVENTS["gravis_smash"][0]
    check("overhead smash: every third swing, 200% in a line 4 blocks long", (game.moves(), named(game.hits())[-2:]),
          ([(1, "gravis_swing"), (1 + cd, "gravis_swing"), (1 + 2 * cd, "gravis_smash")], [(smash, "front", 2 * b), (smash, "far", 2 * b)]))

    for nodes, moves in ((["overhead_smash", "backswing"], ["gravis_swing_back", "gravis_swing_back", "gravis_smash_back"]),
                         (["ground_pound", "backswing"], ["gravis_pound_back"] * 3), (["ground_pound", "overhead_smash"], ["gravis_pound", "gravis_pound", "gravis_smash"])):
        game = Game(weapon, nodes=nodes)
        game.tick(hold=True, count=2 * cd + 1)
        check(f"gravis with {' and '.join(nodes)}", [move for _, move in game.moves()], moves)
    game = Game(weapon, nodes=["overhead_smash", "backswing"])
    game.mob(0, 2.5, name="front")
    game.tick(hold=True, count=2 * cd + 1)
    game.tick(count=20)
    first, second = EVENTS["gravis_smash_back"]
    check("overhead smash with backswing: the smash, then the backhand", named(game.hits())[-2:], [(1 + 2 * cd + first, "front", 2 * b), (1 + 2 * cd + second, "front", b * 2 // 5)])


# =============================================================== Hasta
def hasta():
    weapon, b = "test_hasta", PLAIN["test_hasta"]
    thrust, full = EVENTS["hasta_thrust"][0], CHARGE_TICKS["hasta"]

    game = Game(weapon)
    cd = cooldown(game)
    game.mob(0, 2, name="first"), game.mob(0, 3.5, name="second"), polar(game, 30, 2.5)
    game.tick(hold=True, count=cd + 1)
    game.tick(count=20)
    check("hasta: a thrust through everything on the view line, 4 blocks", (game.moves(), named(game.hits())),
          ([(1, "hasta_thrust"), (1 + cd, "hasta_thrust_high")],
           [(1 + thrust, "first", b), (1 + thrust, "second", b), (1 + cd + EVENTS["hasta_thrust_high"][0], "first", b), (1 + cd + EVENTS["hasta_thrust_high"][0], "second", b)]))

    game = Game(weapon, nodes=["long_thrust"])
    game.mob(0, 2, name="first"), game.mob(0, 6.5, name="far")
    game.tick(hold=True, count=cd + full + 6)
    game.tick(count=20)
    long = cd + full + EVENTS["hasta_long"][0]
    check("long thrust: the press thrusts at once; held on, the spear is drawn back for the full charge", game.moves()[:3], [(1, "hasta_thrust"), (1 + cd, "hasta_charge"), (cd + full, "hasta_long")])
    check("long thrust: 200%, 7 blocks", named(game.hits())[:3], [(1 + thrust, "first", b), (long, "first", 2 * b), (long, "far", 2 * b)])

    game = Game(weapon, nodes=["low_sweep"])
    wide = polar(game, 50, 3.5)
    game.player.sneaking = True
    game.tick(hold=True, count=1)
    game.tick(count=10)
    check("low sweep: sneaking, 120 degrees wide and 4 blocks long", (game.moves(), named(game.hits())), ([(1, "hasta_low")], [(1 + EVENTS["hasta_low"][0], "50deg", b)]))
    near("low sweep: pushes the enemies away, along the view (1 level of Knockback)", game.motion(wide), (0.0, 0.3, 0.4))

    game = Game(weapon, nodes=["scythe_arc"])
    polar(game, 70, 3.5), game.mob(0, -2, name="behind")
    game.tick(hold=True, count=cd + 1)
    game.tick(count=10)
    check("scythe arc: 150 degrees wide and 4 blocks long, from one side then the other", (game.moves(), named(game.hits())),
          ([(1, "hasta_arc"), (1 + cd, "hasta_arc_left")], [(1 + n * cd + EVENTS["hasta_arc"][0], "70deg", b) for n in range(2)]))

    game = Game(weapon, nodes=["harvest"])
    first = game.mob(0, 3, name="first")
    game.tick(hold=True, count=3 * cd)
    check("harvest: the first three attacks do not pull", game.motion(first), None)
    game.tick(hold=True, count=1)
    game.tick(count=10)
    near("harvest: the fourth attack drags the enemies it hits towards the player", game.motion(first), (0.0, 0.3, -0.4))

    game = Game(weapon, nodes=["trident_throw"])
    game.mob(0, 10, name="target")
    game.player.sneaking = True
    thrown = 1 + EVENTS["hasta_throw"][0]
    game.tick(hold=True, count=thrown)
    check("trident throw: sneaking, the weapon leaves the hand", (game.moves(), [marker.tags >= {"weapons.projectile", "weapons.thrown"} for marker in game.markers()]),
          ([(1, "hasta_throw"), (thrown, "hasta_flight")], [True]))
    game.tick(hold=True, count=2)
    near("trident throw: 2 blocks a tick, straight", game.markers()[0].pos, (EYES[0], EYES[1], EYES[2] + 0.3 + 3 * FLY))
    near("trident throw: the display flies with it", game.displays()[0].pos, game.markers()[0].pos, 0.001)
    game.tick(hold=True, count=30)
    game.tick(count=30)
    hit = thrown + flight_ticks(10) - 1
    # the display is then 0.3 + flight_ticks × 2 blocks from the eyes and comes back 2.5 blocks a tick, caught within 3
    back = math.ceil((0.3 + flight_ticks(10) * FLY - 3) / 2.5)
    caught = hit + back
    check("trident throw: it hits the first enemy, comes back to the hand, and only then the next attack starts", (game.moves()[:5], named(game.hits())[:1]),
          ([(1, "hasta_throw"), (thrown, "hasta_flight"), (hit + 1, "hasta_return"), (caught, "hasta_catch"), (max(1 + cd, caught + 1), "hasta_throw")], [(hit, "target", b)]))
    check("trident throw: at rest the weapon is in the hand again", (game.hidden(), len(game.displays()), len(game.markers())), (False, 0, 0))

    for nodes, wanted in (([], []), (["three_prongs"], [(1 + EVENTS["hasta_prongs"][0], "beside", b)])):
        game = Game(weapon, nodes=nodes)
        game.mob(1, 3, name="beside")
        game.tick(hold=True, count=1)
        game.tick(count=10)
        check(f"three prongs {'bought: 3 blocks wide' if nodes else 'not bought'}, an enemy one block beside the view line", named(game.hits()), wanted)

    for ultimate, wanted in ((0, "hasta_low"), (1, "hasta_low"), (3, "hasta_throw")):
        game = Game(weapon, nodes=["low_sweep", "trident_throw"], ultimate=ultimate)
        game.player.sneaking = True
        game.tick(hold=True)
        check(f"low sweep with trident throw, ultimate of style {ultimate} in use: sneaking", game.moves(), [(1, wanted)])
    for ultimate, wanted in ((0, "hasta_arc"), (2, "hasta_arc"), (3, "hasta_prongs")):
        game = Game(weapon, nodes=["scythe_arc", "three_prongs"], ultimate=ultimate)
        game.tick(hold=True)
        check(f"scythe arc with three prongs, ultimate of style {ultimate} in use", game.moves(), [(1, wanted)])


# =============================================================== Telum
def telum():
    weapon, b = "test_telum", PLAIN["test_telum"]
    full, reach = CHARGE_TICKS["telum"], flight_ticks(10)

    game = Game(weapon)
    cd = cooldown(game)
    game.mob(0, 10, name="target")
    game.tick(hold=True, count=1)
    arrow = game.markers()[0]
    check("telum: the arrow leaves on the first tick; it turns down 3 degrees a tick and hits one enemy",
          (game.moves(), game.score("weapons.p.gravity", arrow), game.score("weapons.p.burst", arrow), game.hidden(), len(game.displays())), ([(1, "telum_shot")], 3, 0, True, 1))
    near("telum: 2 blocks in its first tick from 0.3 blocks ahead of the eyes, then turned down", (*arrow.pos, *arrow.rot), (EYES[0], EYES[1], EYES[2] + 0.3 + FLY, 0.0, 3.0), 0.001)
    game.tick(count=20)
    check("telum: the arrow hits", named(game.hits()), [(reach, "target", b)])
    check("telum: the display draws the bow again after the shot (stages 0 to 3)", [data[1] for _, what, _, data in game.world.log if what == "item" and "stage" in data[1]],
          [f"weapons:move/stage_{stage}" for stage in range(4)])

    game = Game(weapon, nodes=["full_draw"])
    game.mob(0, 10, name="target")
    game.tick(hold=True, count=cd + full + 1)
    flying = [game.score("weapons.p.gravity", marker) for marker in game.markers()]
    game.tick(count=20)
    check("full draw: the press shoots at once; held on, the bow is drawn for the full time", game.moves(), [(1, "telum_shot"), (1 + cd, "telum_charge"), (cd + full, "telum_shot")])
    check("full draw: 200%, an arrow that turns down 1 degree a tick", (named(game.hits()), flying), ([(reach, "target", b), (cd + full + reach - 1, "target", 2 * b)], [1]))

    game = Game(weapon, nodes=["double_nock"])
    game.tick(hold=True, count=2 * cd + 4)
    check("double nock: every third shot looses two arrows", (game.moves()[-1], [tick for tick in game.summons("marker") if tick > 2 * cd]),
          ((1 + 2 * cd, "telum_double"), [1 + 2 * cd + tick for tick in EVENTS["telum_double"]]))

    # a lobbed arrow: 35 degrees above the view, 7 degrees down each tick, until it meets the ground
    x, y, z, pitch, landed = EYES[0], EYES[1], EYES[2] + 0.3, -35.0, None
    for tick in range(1, 25):
        for _ in range(PROJECTILE_STEPS):
            y -= math.sin(math.radians(pitch)) * PROJECTILE_STEP
            z += math.cos(math.radians(pitch)) * PROJECTILE_STEP
            if landed is None and y < 64:
                landed = (tick, z)
        pitch = min(90.0, pitch + 7)
    game = Game(weapon, nodes=["lob"])
    game.mob(0, 10, name="under"), game.mob(0, landed[1] - 0.5, name="landing"), game.mob(1.5, landed[1] - 0.5, name="beside"), game.mob(3, landed[1] - 0.5, name="clear")
    game.player.sneaking = True
    game.tick(hold=True, count=1)
    arrow = game.markers()[0]
    check("lob: sneaking, an arrow shot high that turns down 7 degrees a tick and bursts within 2 blocks",
          (game.moves(), game.score("weapons.p.gravity", arrow), game.score("weapons.p.burst", arrow), round(arrow.rot[1])), ([(1, "telum_lob")], 7, 2, -35 + 7))
    game.tick(count=30)
    check("lob: it deals its damage around where it comes down, not to what it flew over", sorted((name, amount) for _, name, amount in named(game.hits())), [("beside", b), ("landing", b)])
    check("lob: when it comes down", game.hits()[0][0] in (landed[0] - 1, landed[0]), True)
    for ultimate, wanted in ((0, "telum_whistle"), (2, "telum_whistle"), (3, "telum_lob")):
        game = Game(weapon, nodes=["whistling_arrow", "lob"], ultimate=ultimate)
        game.player.sneaking = True
        game.tick(hold=True)
        check(f"whistling arrow with lob, ultimate of style {ultimate} in use: sneaking", game.moves(), [(1, wanted)])

    game = Game(weapon, nodes=["scattershot"])
    game.mob(0, 8, name="middle"), polar(game, 12, 8), polar(game, -12, 8)
    game.tick(hold=True, count=1)
    check("scattershot: three arrows 12 degrees apart", sorted(round(marker.rot[0]) for marker in game.markers()), [-12, 0, 12])
    game.tick(count=20)
    check("scattershot: 45% each", sorted(named(game.hits())), sorted((flight_ticks(8), name, b * 45 // 100) for name in ("middle", "12deg", "-12deg")))


# =============================================================== Focus
def focus():
    weapon, b = "false_orb_of_dominance", PLAIN["false_orb_of_dominance"]
    full, reach = CHARGE_TICKS["focus"], flight_ticks(10)

    game = Game(weapon)
    cd = cooldown(game)
    game.mob(0, 10, name="target"), game.mob(0, 12, name="second")
    game.tick(hold=True, count=1)
    bolt = game.markers()[0]
    check("focus: a bolt on the first tick, straight", (game.moves(), game.score("weapons.p.gravity", bolt), game.score("weapons.p.mend", bolt)), ([(1, "focus_bolt")], 0, 0))
    game.tick(count=20)
    check("focus: it hits the first enemy and stops", named(game.hits()), [(reach, "target", b)])

    game = Game(weapon, nodes=["charged_bolt"])
    game.mob(0, 10, name="target"), game.mob(1.5, 10, name="close"), game.mob(3, 10, name="clear")
    game.tick(hold=True, count=cd + full + 2)
    game.tick(count=20)
    burst = cd + full + EVENTS["focus_release"][0] + reach - 1
    check("charged bolt: the press shoots at once; held on, the next bolt charges for the full time", game.moves(), [(1, "focus_bolt"), (1 + cd, "focus_charge"), (cd + full, "focus_release")])
    check("charged bolt: 250%, bursting within 2 blocks", sorted(named(game.hits())), sorted([(reach, "target", b), (burst, "target", b * 5 // 2), (burst, "close", b * 5 // 2)]))

    game = Game(weapon, nodes=["flame_fan"])
    game.tick(hold=True, count=2 * cd + 1)
    check("flame fan: every third bolt is three bolts, 12 degrees apart",
          (game.moves()[-1], sorted(round(marker.rot[0]) for marker in game.markers() if game.score("weapons.p.life", marker) == PROJECTILE_LIFE - 1)),
          ((1 + 2 * cd, "focus_fan"), [-12, 0, 12]))

    game = Game(weapon, nodes=["arcane_barrage"])
    game.mob(0, 10, name="target")
    game.tick(hold=True, count=2 * cd + 1)
    check("arcane barrage: each bolt gives a charge", game.score("weapons.barrage"), 3)
    game.tick(hold=True, count=2 * cd)
    check("arcane barrage: four charges at most", game.score("weapons.barrage"), 4)
    game.tick(count=cd + 10)
    game.world.log.clear()
    game.player.sneaking = True
    start = game.world.tick + 1
    game.tick(hold=True, count=1)
    game.tick(count=cd + 12)
    check("arcane barrage: sneaking fires them one a tick, 60% each", (game.moves(), sorted(named(game.hits())), game.score("weapons.barrage")),
          ([(start, "focus_barrage")], [(start + tick + reach - 1, "target", b * 3 // 5) for tick in EVENTS["focus_barrage"]], 0))
    game.tick(hold=True, count=1)
    check("arcane barrage: without charges, sneaking shoots a bolt", game.moves()[-1][1], "focus_bolt")

    game = Game(weapon, nodes=["wand_beam"])
    for distance in (5, 12, 19, 21):
        game.mob(0, distance, name=f"at{distance}")
    game.tick(hold=True, count=9)
    share = 4000 // cd  # thousandths of the weapon's hit in one hit of the beam, every 4 ticks
    check("wand beam: a hit every 4 ticks through every enemy within 20 blocks", (game.moves(), named(game.hits())),
          ([(tick, "focus_beam") for tick in (1, 5, 9)], [(tick, name, b * share // 1000) for tick in (1, 5, 9) for name in ("at5", "at12", "at19")]))
    near("wand beam: the same damage a second as the bolts", [(20 / 4) * (b * share // 1000)], [(20 / cd) * b], tolerance=0.01 * b)
    game = Game(weapon, nodes=["wand_beam", "arcane_barrage"])
    game.tick(hold=True, count=4 * 6 + 1)
    check("wand beam with arcane barrage: a charge every 3 hits of the beam", game.score("weapons.barrage"), 7 // 3)

    game = Game(weapon, nodes=["halo"])
    game.mob(0, 10, name="target"), game.mob(3, 10, name="ring"), game.mob(5, 10, name="clear")
    game.tick(hold=True, count=4 * cd + 1)
    game.tick(count=20)
    last = 4 * cd + reach
    check("halo: every fifth bolt deals 80% within 4 blocks of where it lands", (game.moves()[-1][1], sorted(hit for hit in named(game.hits()) if hit[0] >= last)),
          ("focus_bolt", sorted([(last, "target", b * 4 // 5), (last, "ring", b * 4 // 5)])))
    check("halo: the other bolts hit one enemy", [hit for hit in named(game.hits()) if hit[1] != "target" and hit[0] < last], [])

    game = Game(weapon, nodes=["mending_bolt"])
    game.mob(0, 10, name="target")
    friend = game.ally(0, 5, max_hp=1000, hp=500)
    game.tick(hold=True, count=1)
    game.tick(count=20)
    check("mending bolt: it flies through an ally, heals 2% of their max health once, and hits the enemy behind", (game.score("weapons.hp", friend), named(game.hits())), (520, [(reach, "target", b)]))
    game = Game(weapon)
    game.mob(0, 10, name="target")
    friend = game.ally(0, 5, max_hp=1000, hp=500)
    game.tick(hold=True, count=1)
    game.tick(count=20)
    check("mending bolt not bought: the bolt stops on the ally, who takes and gains nothing", (game.score("weapons.hp", friend), named(game.hits())), (500, []))

    for ultimate, wanted in ((0, "focus_beam"), (2, "focus_beam"), (3, "focus_beam"), (1, "focus_bolt")):
        game = Game(weapon, nodes=["wand_beam", "flame_fan"], ultimate=ultimate)
        game.tick(hold=True)
        check(f"wand beam with flame fan, ultimate of style {ultimate} in use", game.moves(), [(1, wanted)])


# =============================================================== the display and the hidden weapon
def display():
    game = Game("test_gladius")
    game.tick(hold=True, count=1)
    shown = game.displays()[0]
    near("display: at the eyes of a player who stands still", shown.pos, EYES, 0.001)
    check("display: a copy of the weapon without its data, through its hold model, gliding to each new place in one tick",
          (str(shown.items["contents"]["components"]["minecraft:item_model"].value()), sorted(set(shown.items["contents"]["components"]) & {"minecraft:custom_data", "minecraft:custom_model_data"}),
           str(shown.nbt.getString("item_display").get()), int(shown.nbt.getIntOr("teleport_duration", 0))),
          ("weapons:test_gladius", [], "head", 1))
    for _ in range(3):
        game.player.pos = (game.player.pos[0], game.player.pos[1], game.player.pos[2] + 0.25)
        game.tick(hold=True)
    near("display: LEAD_TICKS of the player's movement ahead of the eyes", shown.pos, (EYES[0], EYES[1], EYES[2] + 0.75 + LEAD_TICKS * 0.25), 0.001)
    sweep = [move for move in MOVES if move.name == "gladius_sweep"][0].frames
    near("display: turned from the view as the move asks on that tick", shown.rot, sweep.aim(3), 0.06)

    game = Game("test_gravis")
    game.tick(hold=True, count=3)
    give(game.player, "test_acies", 2, slot="hotbar.1")
    game.player.selected = 1
    game.check()
    check("changing weapon during a move: the display goes, the old weapon is shown again, the move ends",
          ("minecraft:custom_model_data" in game.player.items["hotbar.0"]["components"], len(game.displays()), game.score("weapons.move"), game.score("weapons.attack")), (False, 0, 0, 3))
    game.tick(hold=True, count=cooldown_ticks()[1] + 2)  # the cooldown of the swing still runs
    check("changing weapon: the new one attacks once the cooldown is over", game.moves()[-1][1], "acies_stab")

    game = Game("test_gravis")
    game.tick(hold=True, count=3)
    give(game.player, "cinder_helm", 3, slot="armor.head")
    game.check()
    check("changing armour during a move: the move goes on",
          (game.score("weapons.move") > 0, len(game.displays()), game.hidden(), game.score("weapons.uid.head") > UID_BASE), (True, 1, True, True))

    game = Game("test_gravis")
    game.tick(hold=True, count=3)
    game.world.entities.remove(game.player)
    game.tick(count=4)
    check("the player leaves during a move: the display is removed", len(game.displays()), 0)

    game = Game("test_acies")
    game.world.apply_modifier(game.player.items["hotbar.0"], "weapons:move/hide")
    game.tick()
    check("a weapon left hidden (dropped during a move and picked up again) is shown", game.hidden(), False)

    game = Game("test_acies", nodes=["slide_cut"])
    game.mob(0, 2)
    game.player.sprinting = True
    game.tick(hold=True, count=2)
    near("display: a teleport of the player by a move is not taken for movement", game.displays()[0].pos, (game.player.pos[0], game.player.pos[1] + 1.62, game.player.pos[2]), 0.001)


# =============================================================== the trails of the projectiles
def seen(game):
    """Where particles were drawn, in the player's view: blocks to the left, up and ahead of the eyes."""
    return [tuple(where[axis] - EYES[axis] for axis in range(3)) for _, kind, _, where in game.world.log if kind == "particle"]


def weapon_point(move, share):
    """A point of the weapon on the first tick of a move, in the player's view: `share` of the
    way from the grip to the tip."""
    state = [entry for entry in MOVES if entry.name == move][0].frames.state(0)
    category = move.partition("_")[0]
    along = share * state.scale * HOLD[category].length * (1 - HOLD[category].grip)
    return tuple(hand + along * row[1] for hand, row in zip(state.hand, state.rotation))


def trails():
    for weapon, move, where in (("test_telum", "telum_shot", "the grip of the bow"), ("false_orb_of_dominance", "focus_bolt", "the head of the staff")):
        game = Game(weapon)
        game.tick(hold=True)
        game.tick(count=4)
        drawn = seen(game)
        start = weapon_point(move, LEAVES[move.partition("_")[0]])
        check(f"{weapon}: the trail starts at {where}, less than a step from it and never nearer to the player",
              (math.dist(drawn[0], start) <= PROJECTILE_STEP + 0.05, min(spot[2] for spot in drawn) >= start[2] - 0.01), (True, True))
        joined = [spot for spot in drawn if spot[2] >= TRAIL_START + TRAIL_JOIN + 0.5]
        check(f"{weapon}: {TRAIL_JOIN:g} blocks on, the trail is on the path of the projectile", (len(joined) >= 2, max(abs(spot[0]) for spot in joined) <= 0.01), (True, True))

    game = Game("test_hasta", nodes=["trident_throw"])
    game.player.sneaking = True
    game.tick(hold=True)
    game.tick(count=8)
    check("a thrown weapon leaves no trail: the weapon itself is seen", (game.moves()[0][1], seen(game)), ("hasta_throw", []))


# =============================================================== the numbers of the copies
def number_of(item):
    return int(item["components"]["minecraft:custom_data"].getCompound("weapon").get().getIntOr("uid", 0))


def number(game, slot):
    return number_of(game.player.items[slot])


def copies():
    game = Game("test_acies")
    given = []
    for _ in range(3):
        game.world.run("weapons:instance/new_uid", game.context())
        given.append(int(game.world.storage["weapons:tmp"].getCompound("instance").get().getIntOr("uid", 0)))
        game.check()  # a tick goes by: the pack reads the held weapon again
    check("copies made one after the other while the same weapon is held: a number each", (len(set(given)), min(given) > UID_BASE), (3, True))

    # copies of the first counter, which gave one number to all of them
    game = Game("test_acies")
    slots = ["hotbar.0"]
    for index, weapon in enumerate(("test_gladius", "test_gravis", "test_hasta"), start=1):
        give(game.player, weapon, 2, slot=f"hotbar.{index}")
        slots.append(f"hotbar.{index}")
    used = []
    for index in (1, 2, 3):
        game.player.selected = index
        game.check()
        game.steady()
        game.tick(hold=True, count=30)
        game.tick(count=10)
        used.append((game.score("weapons.attack"), game.moves()[-1][1].partition("_")[0]))
    check("old copies that share a number, held one after the other: each one attacks as its own category", used, [(4, "gladius"), (5, "gravis"), (6, "hasta")])
    numbers = [number(game, slot) for slot in slots]
    check("each one took a number of its own when it was held", (len(set(numbers)), min(numbers) > UID_BASE), (4, True))
    game.check()
    game.check()
    check("a copy with a number of its own keeps it", [number(game, slot) for slot in slots], numbers)

    give(game.player, "cinder_helm", 2, slot="armor.head")
    game.check()
    check("an old armour piece takes a new number when it is worn", (number(game, "armor.head") > UID_BASE, game.score("weapons.uid.head")), (True, number(game, "armor.head")))


# =============================================================== the training dummy
def dummies():
    weapon, b, cd = "test_gladius", PLAIN["test_gladius"], cooldown(Game("test_gladius"))
    game = Game(weapon)
    stand = game.dummy(0, 2)
    game.tick()
    boxes = game.boxes()
    check("a training dummy has a click box on it, wider and taller than the armor stand",
          ([box.pos for box in boxes], [(float(box.nbt.getFloatOr("width", 0.0)) > stand.width, float(box.nbt.getFloatOr("height", 0.0)) > stand.height) for box in boxes]), ([stand.pos], [(True, True)]))
    game.tick(hold=True, on=boxes[0], count=2 * cd + 1)
    game.tick(count=10)
    check("right clicks aimed at the dummy go to its box, never to the weapon: the weapon attacks all the same, at its speed",
          (game.moves(), game.score("weapons.dummy.total", stand)), ([(2, "gladius_sweep"), (2 + cd, "gladius_sweep_left"), (2 + 2 * cd, "gladius_sweep")], 3 * b))
    game.tick(hold=True, count=1)
    game.tick(count=10)
    check("a click that misses the box (out of reach, or beside the dummy) is the weapon's own", (len(game.moves()), game.score("weapons.dummy.total", stand)), (4, 4 * b))
    stand.pos = (stand.pos[0] + 1.0, stand.pos[1], stand.pos[2])
    game.tick()
    check("the box goes where its dummy goes", [box.pos for box in game.boxes()], [stand.pos])
    game.world.entities.remove(stand)
    game.tick()
    check("the dummy is removed: its box goes too", game.boxes(), [])

    game = Game(weapon)
    stand = game.dummy(0, 2, old=True)
    give(stand, "test_acies", 5, slot=stand.slot("weapon.mainhand"))
    game.tick()
    dropped = [entity for entity in game.world.entities if entity.type == "minecraft:item"]
    check("a dummy placed before: no arms, no slot gives or takes an item, and the weapon it was handed is dropped at its feet",
          (str(stand.nbt.get("ShowArms")), str(stand.nbt.get("DisabledSlots")), stand.items, [(entity.pos, entity.items["contents"]["id"], number_of(entity.items["contents"])) for entity in dropped]),
          ("0b", "4144959", {}, [(stand.pos, "minecraft:carrot_on_a_stick", 5)]))
    game.tick(count=3)
    check("it is stripped once", (len([entity for entity in game.world.entities if entity.type == "minecraft:item"]), len(game.boxes())), (1, 1))


print("one plain hit:", PLAIN)
run(acies, gladius, gravis, hasta, telum, focus, display, trails, copies, dummies)
