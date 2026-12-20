"""The nodes of the Berserker style of the Gravis tree, played on the model world
(src/data/weapons/module/nodes/gravis_berserker.bolt). What is expected is worked out from
the texts of the nodes (definitions/tree_gravis.bolt); the numbers the texts do not give are
read from the module of the style (NODE)."""
import re
from pathlib import Path

from check_abilities import PACED, EVENTS, PLAIN, WEAPON, named, numbers, play, swing, things
from game.player import Game
from game.report import check

from landryl.terrain import CLIMB

MODULE = Path(__file__).resolve().parents[2] / "src/data/weapons/module/nodes/gravis_berserker.bolt"
# the constants of the style's module (the numbers of the texts, and the choices to tune)
NODE = {name: float(value) if "." in value else int(value)
        for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", MODULE.read_text(encoding="utf-8"), re.M)}


def leap_and_fall(height, nodes):
    """A Leap Slam whose player peaks `height` blocks above where they land (the model has no
    physics: the case flies the player itself). Lands at (0.5, 64, 10.5)."""
    game = play("gravis", "leap_slam", nodes=nodes)
    game.mob(0, 12, name="close")       # 2 blocks from the landing: the plain slam
    game.mob(0, 15, name="inner")       # 5 blocks: only a widened slam
    game.mob(0, 16.7, name="edge")      # 6.7 blocks: only a slam 4 blocks wider
    game.mob(0, 18.3, name="outside")   # 8.3 blocks: never
    game.cast("leap_slam")
    game.tick(hold=True)
    game.player.on_ground = False
    for step in range(1, 9):
        game.player.pos = (0.5, 64.0 + height, 0.5 + step + 1)
        game.tick(hold=True)
    game.player.pos = (0.5, 64.0, 10.5)
    game.player.on_ground = True
    game.tick(count=4)
    return game


def tremor():
    b, n = PACED["gravis"], numbers("gravis")
    slam = b * n["LEAP_FACTOR"] // 1000
    game = leap_and_fall(8, ["tremor"])  # a fall of 8 blocks: 4 blocks wider, reach 7
    check("tremor: fallen 8 blocks, the slam is 4 blocks wider", sorted((name, amount) for _, name, amount in named(game.hits())),
          sorted((name, slam) for name in ("close", "inner", "edge")))
    game = leap_and_fall(8, [])
    check("tremor not bought: the same fall, the plain slam only", sorted((name, amount) for _, name, amount in named(game.hits())), [("close", slam)])
    game = leap_and_fall(0, ["tremor"])
    check("tremor: a flat leap is as wide as ever", sorted((name, amount) for _, name, amount in named(game.hits())), [("close", slam)])


def kill_by_swing(game, victim):
    """One swing; ticks until the victim died, then the swing's cooldown."""
    game.tick(hold=True)
    for _ in range(12):
        if game.hits(victim):
            break
        game.tick()
    return game


def ragdoll():
    b = PLAIN["gravis"]
    body_hit = b * NODE["RAGDOLL_FACTOR"] // 1000

    # the body flies RAGDOLL_BLOCKS from the kill and hits the enemies in its way
    game = Game(WEAPON["gravis"], nodes=["ragdoll"])
    victim = game.mob(0, 2.5, health=1.0, name="victim")  # dies at z=3; the body flies to z=9
    game.mob(0, 5.5, name="first"), game.mob(0, 8, name="second"), game.mob(0, 10.7, name="beyond")
    kill_by_swing(game, victim)
    check("ragdoll: a swing that kills throws a body", len(things(game, "weapons.thing")), 1)
    game.tick(count=NODE["RAGDOLL_LIFE"] + 2)
    check("ragdoll: the body hits the enemies in its 6 blocks for 80%, once each",
          sorted((name, amount) for _, name, amount in named(game.hits()) if name != "victim"),
          sorted([("first", body_hit), ("second", body_hit)]))
    check("ragdoll: the body is gone after its flight", things(game, "weapons.thing"), [])

    # a wall higher than a step stops the body; it slides up a step
    for high, stopped in ((CLIMB + 1, True), (CLIMB, False)):
        game = Game(WEAPON["gravis"], nodes=["ragdoll"])
        victim = game.mob(0, 2.5, health=1.0, name="victim")
        game.mob(0, 7.5, name="behind the wall").pos = (0.5, 64.0 + high, 8.0)
        for z in range(5, 12):
            for height in range(64, 64 + high):
                game.world.solid.add((0, height, z))
        kill_by_swing(game, victim)
        game.tick(count=NODE["RAGDOLL_LIFE"] + 2)
        check(f"ragdoll: a wall of {high} blocks {'stops the body' if stopped else 'is a step: the body slides up onto it, to the enemy there'}",
              ([name for _, name, _ in named(game.hits()) if name != "victim"], things(game, "weapons.thing")), ([] if stopped else ["behind the wall"], []))

    # only a swing throws the body: an ability that kills does not
    game = play("gravis", "bloodthirst", nodes=["ragdoll"])
    game.mob(0, 2, health=1.0, name="victim"), game.mob(0, 6.5, name="bystander")
    game.cast("bloodthirst")
    game.tick(count=1 + EVENTS["gravis_thirst"][0] + NODE["RAGDOLL_LIFE"] + 2)
    check("ragdoll: an ability that kills throws no body", ([hit for hit in named(game.hits()) if hit[1] != "victim"], things(game, "weapons.thing")), ([], []))

    # without the node
    game = Game(WEAPON["gravis"])
    victim = game.mob(0, 2.5, health=1.0, name="victim")
    game.mob(0, 5.5, name="first")
    kill_by_swing(game, victim)
    game.tick(count=NODE["RAGDOLL_LIFE"] + 2)
    check("ragdoll not bought: a kill throws nothing", ([hit for hit in named(game.hits()) if hit[1] != "victim"], things(game, "weapons.thing")), ([], []))


def bloodbath():
    b = PLAIN["gravis"]
    soaked = b * NODE["BLOODBATH_FACTOR"] // 1000

    game = Game(WEAPON["gravis"], nodes=["bloodbath"])
    victim = game.mob(0, 1.8, health=1.0, name="victim")  # the pool is left at z=2.3
    game.mob(0, 2.6, name="foe")
    swing(game)  # kills the victim; the player is not in the pool yet (1.8 blocks away)
    check("bloodbath: an enemy killed leaves a pool of blood", (len(things(game, "weapons.bloodbath")), len(game.hits(victim))), (1, 1))
    game.player.pos = (0.5, 64.0, 2.1)  # standing in the pool
    swing(game)
    game.tick(count=NODE["BLOODBATH_TICKS"])  # the pool is over
    check("bloodbath: the pool lasts 6 s", things(game, "weapons.bloodbath"), [])
    swing(game)
    foe_hits = [amount for _, name, amount in named(game.hits()) if name == "foe"]
    check("bloodbath: in the pool the swing deals 20% more, before and after it the plain hit", foe_hits, [b, soaked, b])

    game = Game(WEAPON["gravis"])
    victim = game.mob(0, 1.8, health=1.0, name="victim")
    game.mob(0, 2.6, name="foe")
    swing(game)
    game.player.pos = (0.5, 64.0, 2.1)
    swing(game)
    foe_hits = [amount for _, name, amount in named(game.hits()) if name == "foe"]
    check("bloodbath not bought: no pool, no boost", (things(game, "weapons.bloodbath"), foe_hits), ([], [b, b]))


def mend(game, amount):
    """A heal of `amount` virtual health (weapons:health/mend), as an ability would ask for
    it; returns what the player gained."""
    before = game.score("weapons.hp")
    game.world.set_score("#heal", "weapons.calc", amount)
    game.world.run("weapons:health/mend", game.context())
    return game.score("weapons.hp") - before


def death_wish():
    b = PLAIN["gravis"]
    raging = b * NODE["DEATH_WISH_DEALT"] // 1000

    game = Game(WEAPON["gravis"], nodes=["death_wish"])
    game.mob(0, 2, name="foe")
    top = game.score("weapons.max_hp")
    game.world.set_score(game.player, "weapons.hp", top // 2 - 100)
    swing(game)
    game.world.set_score(game.player, "weapons.hp", top // 2 + 100)
    swing(game)
    foe_hits = [amount for _, name, amount in named(game.hits()) if name == "foe"]
    check("death wish: 35% more damage below half health, none above it", foe_hits, [raging, b])
    check("death wish: above half health everything heals half as much", mend(game, 400), 400 * NODE["DEATH_WISH_HEALED"] // 1000)
    game.world.set_score(game.player, "weapons.hp", top // 4)
    check("death wish: below half health a heal is whole", mend(game, 400), 400)

    game = Game(WEAPON["gravis"])
    game.mob(0, 2, name="foe")
    top = game.score("weapons.max_hp")
    game.world.set_score(game.player, "weapons.hp", top // 2 - 100)
    swing(game)
    foe_hits = [amount for _, name, amount in named(game.hits()) if name == "foe"]
    game.world.set_score(game.player, "weapons.hp", top // 2 + 100)
    check("death wish not bought: plain damage below half, whole heals above it", (foe_hits, mend(game, 400)), ([b], 400))


def thrown_enemy(nodes):
    """An Intimidating Cry that throws one enemy, 3 blocks ahead; returns the game and the
    enemy once the roar has sounded (the model has no physics: the case flies the enemy)."""
    game = play("gravis", "intimidating_cry", nodes=nodes)
    thrown = game.mob(0, 3, name="thrown")
    game.cast("intimidating_cry")
    game.tick(count=1 + EVENTS["gravis_cry"][0])
    return game, thrown


def collateral():
    b = PACED["gravis"]
    crash = b * NODE["COLLATERAL_FACTOR"] // 1000

    # a wall behind the thrown enemy: it takes 100% itself
    game, thrown = thrown_enemy(["collateral"])
    for height in (64, 65):
        game.world.solid.add((0, height, 6))
    thrown.pos = (0.5, 64.0, 5.5)  # flung against the wall at z=6
    game.tick()
    game.tick(count=5)
    check("collateral: an enemy flung into a wall takes 100%, once", named(game.hits()), [(2 + EVENTS["gravis_cry"][0], "thrown", crash)])

    # another enemy in the way: it takes 100%, the flung one nothing
    game, thrown = thrown_enemy(["collateral"])
    bystander = game.mob(0, 10.5, name="bystander")  # outside the roar
    thrown.pos = (0.5, 64.0, 10.2)  # flung into the bystander
    game.tick()
    game.tick(count=5)
    check("collateral: what a flung enemy crashes into takes 100%, the flung one nothing",
          named(game.hits()), [(2 + EVENTS["gravis_cry"][0], "bystander", crash)])

    # a wall reached too late: the throw is over
    game, thrown = thrown_enemy(["collateral"])
    for height in (64, 65):
        game.world.solid.add((0, height, 6))
    game.tick(count=NODE["COLLATERAL_TICKS"] + 1)
    thrown.pos = (0.5, 64.0, 5.5)
    game.tick(count=3)
    check("collateral: a wall met after the throw is no crash", game.hits(), [])

    # without the node
    game, thrown = thrown_enemy([])
    for height in (64, 65):
        game.world.solid.add((0, height, 6))
    thrown.pos = (0.5, 64.0, 5.5)
    game.tick(count=3)
    check("collateral not bought: nothing crashes", game.hits(), [])


CASES = [tremor, ragdoll, bloodbath, death_wish, collateral]
