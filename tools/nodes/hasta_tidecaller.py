"""The sub effects and the keystone of the Tidecaller style of the Hasta tree, played on the
model world (src/data/weapons/module/nodes/hasta_tidecaller.bolt). What is expected is worked
out from the texts of the nodes (definitions/tree_hasta.bolt); the numbers the texts do not
give are read from the module of the style (NODE) and from the hasta abilities (numbers)."""
import re
from pathlib import Path

from check_abilities import EVENTS, PLAIN, WEAPON, game_node_name, lands, named, node_cost, numbers, swing, things
from game.player import Game
from game.report import check, near
from game.world import snbt

from landryl.abilities import MANA_REGEN, MANA_UNIT, ability_mana
from landryl.terrain import CLIMB

MODULE = Path(__file__).resolve().parents[2] / "src/data/weapons/module/nodes/hasta_tidecaller.bolt"
# the constants of the style's module (the numbers of the texts, and the choices to tune)
NODE = {name: float(value) if "." in value else int(value)
        for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", MODULE.read_text(encoding="utf-8"), re.M)}


def amounts(game, name):
    return [amount for _, hit, amount in named(game.hits()) if hit == name]


def rolled():
    """The tick the wave of Tidal Wave is left, counted from the cast."""
    return 1 + EVENTS["hasta_tide"][0]


def soaked():
    b, n = PLAIN["hasta"], numbers("hasta")
    plain_bolt = b * n["LANCE_FACTOR"] // 1000
    boosted = plain_bolt * NODE["SOAKED_MORE"] // 1000

    # the wave leaves a puddle every PUDDLE_EVERY blocks, each for 8 s
    game = Game(WEAPON["hasta"], nodes=["soaked"])
    game.cast("tidal_wave", test=True)
    game.tick(count=rolled() + n["WAVE_TICKS"] + 2)
    puddles = things(game, "weapons.puddle")
    wanted = len([age for age in range(1, n["WAVE_TICKS"] + 1) if age % NODE["PUDDLE_EVERY"] == 0])
    check("soaked: the wave leaves a puddle every PUDDLE_EVERY blocks of its way", len(puddles), wanted)
    near("soaked: the first puddle lies on the wave's way", puddles[0].pos if puddles else None, (0.5, 64.0, 1.5 + NODE["PUDDLE_EVERY"]))
    game.tick(count=NODE["PUDDLE_TICKS"] + n["WAVE_TICKS"])
    check("soaked: the puddles are gone after 8 s", things(game, "weapons.puddle"), [])

    # the whirlpool leaves one under itself, which outlives it
    game = Game(WEAPON["hasta"], nodes=["soaked"])
    game.cast("whirlpool", test=True)
    opened = 1 + EVENTS["hasta_pool"][0]
    game.tick(count=opened + 2)
    pool_puddles = things(game, "weapons.puddle")
    near("soaked: the whirlpool leaves a puddle under it", pool_puddles[0].pos if pool_puddles else None, (0.5, 64.0, 0.5 + n["POOL_RANGE"]))
    game.tick(count=n["POOL_TICKS"] + 10)
    check("soaked: the puddle outlives the whirlpool", len(things(game, "weapons.puddle")), 1)

    # an enemy in water takes 30% more from the bolt of Storm Lance, and passes it on to
    # another enemy in water too far for the bolt's own jumps
    game = Game(WEAPON["hasta"], nodes=["soaked"])
    game.mob(0, 8, name="wet"), game.mob(5.5, 8, name="far")
    game.world.blocks[(0, 64, 8)] = "minecraft:water"
    game.world.blocks[(-5, 64, 8)] = "minecraft:water"
    game.cast("storm_lance", test=True)
    at = lands(1 + EVENTS["hasta_lance"][0], 8)
    game.tick(count=at + 6)
    check("soaked: 30% more in water, and the bolt passes on to the other enemy in water",
          named(game.hits()), [(at, "wet", boosted), (at + 1, "far", boosted)])

    # dry land, or no node: the plain bolt, and nothing passes on
    game = Game(WEAPON["hasta"], nodes=["soaked"])
    game.mob(0, 8, name="dry")
    game.cast("storm_lance", test=True)
    game.tick(count=at + 6)
    check("soaked: an enemy on dry land takes the plain bolt", named(game.hits()), [(at, "dry", plain_bolt)])
    game = Game(WEAPON["hasta"])
    game.mob(0, 8, name="wet"), game.mob(5.5, 8, name="far")
    game.world.blocks[(0, 64, 8)] = "minecraft:water"
    game.world.blocks[(-5, 64, 8)] = "minecraft:water"
    game.cast("storm_lance", test=True)
    game.tick(count=at + 6)
    check("soaked: without the node water changes nothing", (named(game.hits()), things(game, "weapons.puddle")), ([(at, "wet", plain_bolt)], []))

    # a puddle counts as standing in water
    game = Game(WEAPON["hasta"], nodes=["soaked"])
    game.cast("tidal_wave", test=True)
    game.tick(count=rolled() + n["WAVE_TICKS"] + 2)
    game.mob(0, 1 + NODE["PUDDLE_EVERY"], name="on the puddle")  # where the first puddle lies
    game.cast("storm_lance", test=True)
    at = lands(game.world.tick + 1 + EVENTS["hasta_lance"][0], 1 + NODE["PUDDLE_EVERY"])
    game.tick(count=12 + EVENTS["hasta_lance"][0])
    check("soaked: an enemy on a puddle takes 30% more too", named(game.hits()), [(at, "on the puddle", boosted)])


def undertow():
    b, n = PLAIN["hasta"], numbers("hasta")
    wave_hit = b * n["WAVE_FACTOR"] // 1000

    # a wall at 6 blocks, higher than a step, turns the wave back: the enemy is hit a second
    # time and carried back
    game = Game(WEAPON["hasta"], nodes=["undertow"])
    caught = game.mob(0, 4, name="caught")
    for height in range(64, 65 + CLIMB):
        game.world.solid.add((0, height, 6))
    game.cast("tidal_wave", test=True)
    game.tick(count=rolled() + 2 * n["WAVE_TICKS"] + 4)
    check("undertow: the enemy is hit a second time when the wave falls back", amounts(game, "caught"), [wave_hit, wave_hit])
    check("undertow: it is dragged back towards the player", caught.pos[2] < 4.5, True)
    check("undertow: the wave turned once and is gone", [e for e in game.world.entities if "weapons.wave" in e.tags], [])

    # without the node the wave stalls at the wall: one hit, the enemy pushed to the wall
    game = Game(WEAPON["hasta"])
    caught = game.mob(0, 4, name="caught")
    for height in range(64, 65 + CLIMB):
        game.world.solid.add((0, height, 6))
    game.cast("tidal_wave", test=True)
    game.tick(count=rolled() + 2 * n["WAVE_TICKS"] + 4)
    check("undertow: without the node one hit, carried to the wall", (amounts(game, "caught"), caught.pos[2] > 5.0), ([wave_hit], True))


def quench():
    n = numbers("hasta")

    def lay(game):
        game.world.blocks[(0, 63, 4)] = "minecraft:lava"
        game.world.blocks[(0, 64, 6)] = "minecraft:fire"
        burning = game.mob(0, 8, name="burning")
        burning.nbt.put("Fire", snbt("{Fire:40s}").get("Fire"))
        return burning

    # the wave turns the lava it touches to stone, puts out the fire block and the enemy
    game = Game(WEAPON["hasta"], nodes=["quench"])
    burning = lay(game)
    game.cast("tidal_wave", test=True)
    game.tick(count=rolled() + 8)
    check("quench: the lava is stone, the fire is out, the enemy no longer burns",
          (game.world.block((0, 63, 4)), game.world.block((0, 64, 6)), str(burning.nbt.get("Fire").toString())),
          ("minecraft:stone", "minecraft:air", "0s"))
    game.tick(count=NODE["QUENCH_TICKS"] + 2)
    check("quench: after 10 s the lava is back and nothing is left",
          (game.world.block((0, 63, 4)), [e for e in game.world.entities if "weapons.quench_stone" in e.tags]),
          ("minecraft:lava", []))

    # the lava comes back when its player leaves
    game = Game(WEAPON["hasta"], nodes=["quench"])
    lay(game)
    game.cast("tidal_wave", test=True)
    game.tick(count=rolled() + 8)
    check("quench: the stone holds while its player is there", game.world.block((0, 63, 4)), "minecraft:stone")
    game.world.entities.remove(game.player)
    game.tick(count=2)
    check("quench: the lava is back when its player leaves", game.world.block((0, 63, 4)), "minecraft:lava")

    # without the node the water changes nothing
    game = Game(WEAPON["hasta"])
    burning = lay(game)
    game.cast("tidal_wave", test=True)
    game.tick(count=rolled() + 8)
    check("quench: without the node fire and lava stay",
          (game.world.block((0, 63, 4)), game.world.block((0, 64, 6)), str(burning.nbt.get("Fire").toString())),
          ("minecraft:lava", "minecraft:fire", "40s"))


def maelstrom():
    n = numbers("hasta")

    # the wave drags the enemy it reached towards the player instead of carrying it along
    game = Game(WEAPON["hasta"], nodes=["maelstrom"])
    dragged = game.mob(0, 5, name="dragged")
    game.cast("tidal_wave", test=True)
    game.tick(count=rolled() + 8)
    check("maelstrom: the wave does not carry the enemy along", dragged.pos, (0.5, 64.0, 5.5))
    near("maelstrom: it is dragged towards the player instead", Game.motion(dragged), (0.0, 0.0, (0.5 - 5.5) * NODE["MAEL_PULL"] / 1000), 0.01)
    game = Game(WEAPON["hasta"])
    dragged = game.mob(0, 5, name="dragged")
    game.cast("tidal_wave", test=True)
    game.tick(count=rolled() + 8)
    check("maelstrom: without the node the wave carries it along", (dragged.pos[2] > 5.5, Game.motion(dragged)), (True, None))

    # a hit whose Knockback would push the enemy away throws it to the player instead
    game = Game(WEAPON["hasta"], nodes=["maelstrom"])
    pushed = game.mob(0, 2, name="pushed")
    game.world.set_score(game.player, "weapons.enchantment.knockback", 1)
    swing(game)
    near("maelstrom: the Knockback of a hit pulls the enemy to the player instead", Game.motion(pushed), (0.0, 0.42, (0.5 - 2.5) * 140 / 1000), 0.01)
    game = Game(WEAPON["hasta"])
    pushed = game.mob(0, 2, name="pushed")
    game.world.set_score(game.player, "weapons.enchantment.knockback", 1)
    swing(game)
    motion = Game.motion(pushed)
    check("maelstrom: without the node the Knockback pushes it away", (motion[2] > 0, motion[1]), (True, 0.3))


def rainmaker():
    b, n = PLAIN["hasta"], numbers("hasta")
    opened = 1 + EVENTS["hasta_pool"][0]
    far = ((2 * n["POOL_RANGE"]) * (100 + NODE["RAIN_MORE"]) // 100) / 2  # how far the look reaches with the bonus

    # under the rain the whirlpool is placed 30% farther, and reaches 30% farther around
    game = Game(WEAPON["hasta"], nodes=["rainmaker"])
    game.world.raining = True
    game.cast("whirlpool", test=True)
    game.tick(count=opened + 2)
    pool = things(game, "weapons.thing")
    near("rainmaker: under the rain the whirlpool lands 30% farther", pool[0].pos if pool else None, (0.5, 64.0, 0.5 + far))
    game.mob(0, far + 3.1, name="edge")  # 3.1 blocks from the pool: only a widened pool reaches it
    game.tick(count=22)
    check("rainmaker: the whirlpool reaches 30% farther around", amounts(game, "edge"), [b * n["POOL_FACTOR"] // 1000])

    # no rain: as written
    game = Game(WEAPON["hasta"], nodes=["rainmaker"])
    game.cast("whirlpool", test=True)
    game.tick(count=opened + 2)
    pool = things(game, "weapons.thing")
    game.mob(0, n["POOL_RANGE"] + 3.1, name="edge")
    game.tick(count=22)
    check("rainmaker: with no rain the whirlpool is as written", (pool[0].pos[2] if pool else None, amounts(game, "edge")), (0.5 + n["POOL_RANGE"], []))

    # rain under a roof is no rain (the test of Riptide)
    game = Game(WEAPON["hasta"], nodes=["rainmaker"])
    game.world.raining, game.world.roofed = True, True
    game.cast("whirlpool", test=True)
    game.tick(count=opened + 2)
    pool = things(game, "weapons.thing")
    check("rainmaker: rain under a roof gives nothing", pool[0].pos[2] if pool else None, 0.5 + n["POOL_RANGE"])

    # the bonus is 30, once, when a second ability of the style starts while the first is at
    # work (the flight of the bolt grows by 30%, not by 60%)
    game = Game(WEAPON["hasta"], nodes=["rainmaker"])
    game.world.raining = True
    game.cast("whirlpool", test=True)
    game.tick(count=opened + 2)
    game.cast("storm_lance", test=True)
    thrown = game.world.tick + 1 + EVENTS["hasta_lance"][0]
    game.tick(count=thrown - game.world.tick)
    bolts = [e for e in game.world.entities if "weapons.projectile" in e.tags]
    life = game.score("weapons.p.life", bolts[0]) if bolts else None
    check("rainmaker: the bonus is given once, not twice, to a second ability of the style",
          life, n["LANCE_LIFE"] * (100 + NODE["RAIN_MORE"]) // 100 - 1)

    # without the node the rain gives nothing
    game = Game(WEAPON["hasta"])
    game.world.raining = True
    game.cast("whirlpool", test=True)
    game.tick(count=opened + 2)
    pool = things(game, "weapons.thing")
    check("rainmaker: without the node the rain gives nothing", pool[0].pos[2] if pool else None, 0.5 + n["POOL_RANGE"])

    # the mana half: under the rain Whirlpool (and Storm Lance) cost half the mana
    cost = ability_mana("hasta", "whirlpool", node_cost("hasta", game_node_name("hasta", "whirlpool")))

    def rain_game(raining, roofed=False):
        made = Game(WEAPON["hasta"], nodes=["rainmaker", "whirlpool"])
        made.world.raining, made.world.roofed = raining, roofed
        made.world.set_score(made.player, "weapons.id.manaRegen", -MANA_REGEN)  # the pool stands still
        return made

    def spent(made):
        made.cast("whirlpool")
        made.tick(count=3)
        return (made.score("weapons.mana_max") * MANA_UNIT - made.score("weapons.mana")) // MANA_UNIT

    check(f"rainmaker: under the rain the whirlpool costs half the mana ({cost // 2} of {cost})", spent(rain_game(True)), cost // 2)
    check("rainmaker: with no rain it costs what is written", spent(rain_game(False)), cost)
    check("rainmaker: rain under a roof is no rain", spent(rain_game(True, roofed=True)), cost)
    game = Game(WEAPON["hasta"], nodes=["whirlpool"])  # without the node
    game.world.raining = True
    game.world.set_score(game.player, "weapons.id.manaRegen", -MANA_REGEN)
    check("rainmaker: without the node the rain changes no cost", spent(game), cost)


CASES = [soaked, undertow, quench, maelstrom, rainmaker]
