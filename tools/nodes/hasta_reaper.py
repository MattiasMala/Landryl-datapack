"""The sub effects of the Reaper style of the Hasta tree
(src/data/weapons/module/nodes/hasta_reaper.bolt), played on the model world. What is
expected comes from the texts of definitions/tree_hasta.bolt; the numbers the texts do not
give are read from the constants of the module."""
import re
from pathlib import Path

from check_abilities import EVENTS, PLAIN, WEAPON, amounts, game_node_name, named, node_cost, numbers, play, polar, swing, things
from game.player import Game
from game.report import check

from landryl.abilities import MANA_REGEN, MANA_UNIT, ability_mana

ROOT = Path(__file__).resolve().parents[2]
MODULE = (ROOT / "src/data/weapons/module/nodes/hasta_reaper.bolt").read_text(encoding="utf-8")
N = {name: int(value) for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+)\s*(?:#.*)?$", MODULE, re.M)}
BASE = PLAIN["hasta"]
A = numbers("hasta")
SOULS_MOST = A["SOULS_MOST"]
REAP_AT = 1 + EVENTS["hasta_reap"][0]


def kill(game, right=0, ahead=2, name="victim"):
    """An enemy a swing of the player kills; returns the tick of the killing blow."""
    game.mob(right, ahead, name=name, health=1.0)
    swing(game)
    return [tick for tick, hit, _ in named(game.hits()) if hit == name][0]


def blood_pact():
    # with the node and a Hasta weapon an ability's mana (after every change of its cost) is
    # paid in health instead: 1% of the max health for every 2 mana; it cannot be cast when
    # the player has no more health than it costs
    cost = ability_mana("hasta", "whirlpool", node_cost("hasta", game_node_name("hasta", "whirlpool")))

    def pact_game(nodes):
        made = Game(WEAPON["hasta"], nodes=["whirlpool", *nodes])
        made.world.set_score(made.player, "weapons.id.manaRegen", -MANA_REGEN)  # the pool stands still
        made.world.set_score(made.player, "weapons.hp", made.score("weapons.max_hp"))
        return made

    game = pact_game(["blood_pact"])
    toll = game.score("weapons.max_hp") * cost // 200
    game.world.set_score(game.player, "weapons.mana", 0)
    game.cast("whirlpool", wait=True)
    game.tick(count=3)
    check(f"blood pact: the whirlpool is paid {toll} health (1% of the max for every 2 of its {cost} mana) and needs no mana",
          ((game.score("weapons.rc.hasta.whirlpool") or 0) > 0, game.score("weapons.max_hp") - game.score("weapons.hp"), game.score("weapons.mana")),
          (True, toll, 0))

    # the cost in health follows every change of the mana cost (Spell Cost here)
    game = pact_game(["blood_pact"])
    game.world.set_score(game.player, "weapons.id.spellCost", -50)
    game.cast("whirlpool")
    game.tick(count=3)
    check("blood pact: the health follows every change of the cost (-50% Spell Cost: half the toll)",
          game.score("weapons.max_hp") - game.score("weapons.hp"), game.score("weapons.max_hp") * (cost // 2) // 200)

    # no more health than it costs: refused, nothing taken
    game = pact_game(["blood_pact"])
    game.world.set_score(game.player, "weapons.hp", toll)
    game.cast("whirlpool", wait=True)
    game.tick(count=3)
    check("blood pact: it cannot be cast when the player has no more health than it costs",
          (game.score("weapons.rc.hasta.whirlpool") or 0, game.score("weapons.hp")), (0, toll))

    # a refund gives the health back
    game = pact_game(["blood_pact", "death_grip"])
    game.cast("death_grip")  # nobody to grip: it gives back what it cost
    game.tick(count=1 + EVENTS["hasta_grip"][0] + 2)
    check("blood pact: an ability that found nothing gives the health back",
          (game.score("weapons.cd.hasta.death_grip"), game.score("weapons.hp")), (None, game.score("weapons.max_hp")))

    # without the node the mana pays, and the health stays
    game = pact_game([])
    game.cast("whirlpool")
    game.tick(count=3)
    check("blood pact: without the node the mana pays",
          (game.score("weapons.hp"), game.score("weapons.mana")), (game.score("weapons.max_hp"), (game.score("weapons.mana_max") - cost) * MANA_UNIT))


def corpse_explosion():
    wait, factor = N["CORPSE_WAIT"], N["CORPSE_FACTOR"]
    game = Game(WEAPON["hasta"], nodes=["corpse_explosion"])
    game.mob(2, 2, name="near")
    game.mob(0, 7, name="far")
    slain = kill(game)
    game.tick(count=wait + 2)
    check("corpse explosion: the body bursts for 120% within 3 blocks, a second later",
          (named(game.hits())[-1], amounts(game, "far")), ((slain + wait, "near", BASE * factor // 1000), []))

    # without the node the body does not burst
    game = Game(WEAPON["hasta"])
    game.mob(2, 2, name="near")
    kill(game)
    game.tick(count=wait + 2)
    check("corpse explosion: without the node no burst", amounts(game, "near"), [])


def soul_lantern():
    # 7 enemies reaped: the cap carries SOULS_MOST, the 2 souls past it stay on the ground
    game = play("hasta", "reap", nodes=["soul_lantern"])
    for angle in range(-75, 76, 25):
        polar(game, angle, 2)
    game.cast("reap")
    game.tick(count=REAP_AT)
    check("soul lantern: the souls past the cap stay where they fell",
          (game.score("weapons.a.souls"), len(things(game, "weapons.thing"))), (SOULS_MOST, 7 - SOULS_MOST))

    # walked over with room to carry, they are taken again; a full carrier leaves them
    lantern = things(game, "weapons.thing")[0]
    game.player.pos = lantern.pos
    game.tick(count=2)
    check("soul lantern: a full carrier walking over leaves the souls",
          (game.score("weapons.a.souls"), len(things(game, "weapons.thing"))), (SOULS_MOST, 7 - SOULS_MOST))
    game.world.set_score(game.player, "weapons.a.souls", SOULS_MOST - 2)
    game.tick(count=2)
    check("soul lantern: walked over, the souls are carried again",
          (game.score("weapons.a.souls"), things(game, "weapons.thing")), (SOULS_MOST, []))

    # nobody takes one (the carrier stays full): it is gone after 10 s
    game = play("hasta", "reap", nodes=["soul_lantern"])
    for angle in range(-75, 76, 25):
        polar(game, angle, 2)
    game.cast("reap")
    game.tick(count=REAP_AT)
    lanterns = len(things(game, "weapons.thing"))
    game.tick(count=N["LANTERN_TICKS"] + 2)
    check("soul lantern: a soul nobody took fades after 10 s", (lanterns, things(game, "weapons.thing")), (2, []))

    # without the node the souls past the cap are lost
    game = play("hasta", "reap")
    for angle in range(-75, 76, 25):
        polar(game, angle, 2)
    game.cast("reap")
    game.tick(count=REAP_AT)
    check("soul lantern: without the node the souls past the cap are lost",
          (game.score("weapons.a.souls"), things(game, "weapons.thing")), (SOULS_MOST, []))


def unhallowed_ground():
    factor, life = N["UNHALLOWED_FACTOR"], N["UNHALLOWED_TICKS"]
    # a soul lantern fades: the ground under it stays dark and hits each second for 5 s
    game = play("hasta", "reap", nodes=["soul_lantern", "unhallowed_ground"])
    close = game.mob(0, 1.8, name="close")
    close.health = 10.0 ** 9
    for angle in (-50, -30, 10, 30, 50):
        polar(game, angle, 2.2)
    game.cast("reap")
    game.tick(count=REAP_AT + N["LANTERN_TICKS"] + life + 25)
    reap_hit = BASE * A["REAP_FACTOR"] // 1000
    check("unhallowed ground: where the soul faded, 40% each second for 5 s to the enemies on it",
          amounts(game, "close"), [reap_hit] + [BASE * factor // 1000] * (life // 20))
    check("unhallowed ground: the dark ground is gone after 5 s", things(game, "weapons.thing"), [])

    # a shade fades: the ground stays where it was
    game = Game(WEAPON["hasta"], nodes=["unhallowed_ground"])
    kill(game)
    prey = game.mob(0, 4, name="prey")
    prey.health = 10.0 ** 9
    game.cast("army_of_the_dead", test=True)
    army_at = 1 + EVENTS["hasta_army"][0]
    game.tick(count=army_at + 2)
    shades = len([e for e in things(game, "weapons.thing") if "weapons.shade" in e.tags])
    game.tick(count=A["SHADE_TICKS"] + 2)
    left = things(game, "weapons.thing")
    check("unhallowed ground: where the shade faded the ground stays dark, the shade itself gone",
          (shades, len(left), ["weapons.shade" in e.tags for e in left]), (1, 1, [False]))

    # without the node a fading lantern leaves nothing
    game = play("hasta", "reap", nodes=["soul_lantern"])
    close = game.mob(0, 1.8, name="close")
    close.health = 10.0 ** 9
    for angle in (-50, -30, 10, 30, 50):
        polar(game, angle, 2.2)
    game.cast("reap")
    game.tick(count=REAP_AT + N["LANTERN_TICKS"] + 25)
    check("unhallowed ground: without the node the fade leaves nothing",
          (amounts(game, "close"), things(game, "weapons.thing")), ([reap_hit], []))


def night_harvest():
    souls = N["NIGHT_SOULS"]
    # a kill at night gives 2 souls
    game = Game(WEAPON["hasta"], nodes=["night_harvest"])
    game.world.daytime = 15000
    kill(game)
    check("night harvest: a kill at night gives 2 souls", game.score("weapons.a.souls"), souls)

    # a kill under a roof by day gives them too
    game = Game(WEAPON["hasta"], nodes=["night_harvest"])
    game.world.roofed = True
    kill(game)
    check("night harvest: a kill with no sky above gives 2 souls", game.score("weapons.a.souls"), souls)

    # a kill by day under the sky gives nothing
    game = Game(WEAPON["hasta"], nodes=["night_harvest"])
    kill(game)
    check("night harvest: a kill by day under the sky gives nothing", game.score("weapons.a.souls") or 0, 0)

    # the cap still holds; with Soul Lantern the souls past it stay where the enemy died
    game = Game(WEAPON["hasta"], nodes=["night_harvest"])
    game.world.daytime = 15000
    game.world.set_score(game.player, "weapons.a.souls", SOULS_MOST - 1)
    kill(game)
    check("night harvest: the cap of the souls still holds", game.score("weapons.a.souls"), SOULS_MOST)
    game = Game(WEAPON["hasta"], nodes=["night_harvest", "soul_lantern"])
    game.world.daytime = 15000
    game.world.set_score(game.player, "weapons.a.souls", SOULS_MOST)
    kill(game)
    game.tick()
    lanterns = things(game, "weapons.thing")
    check("night harvest: with Soul Lantern the souls past the cap stay where the enemy died",
          (game.score("weapons.a.souls"), len(lanterns), [round(e.pos[2], 1) for e in lanterns]), (SOULS_MOST, souls, [2.5, 2.5]))

    # without the node a kill at night gives nothing
    game = Game(WEAPON["hasta"])
    game.world.daytime = 15000
    kill(game)
    check("night harvest: without the node a kill at night gives nothing", game.score("weapons.a.souls") or 0, 0)


CASES = [blood_pact, corpse_explosion, soul_lantern, unhallowed_ground, night_harvest]
