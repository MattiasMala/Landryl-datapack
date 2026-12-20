"""The Crusader nodes of the gladius tree (landryl/nodes.py MADE), played on the model world.
What is expected comes from the texts of definitions/tree_gladius.bolt; the numbers the
texts do not give are read from src/data/weapons/module/nodes/gladius_crusader.bolt and
from the files of the abilities and of the attacks."""
import re
from pathlib import Path

from check_abilities import PACED, EVENTS, PLAIN, WEAPON, amounts, lands, move_to, numbers, play, swing, things
from game.player import Game
from game.report import check

from landryl.combat import HEALTH_SCALE

ROOT = Path(__file__).resolve().parents[2]
B = PLAIN["gladius"]


def node_numbers():
    """The constants at the top of the style's module."""
    text = (ROOT / "src/data/weapons/module/nodes/gladius_crusader.bolt").read_text(encoding="utf-8")
    return {name: float(value) if "." in value else int(value) for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", text, re.M)}


N = node_numbers()


def beacon():
    n = numbers("gladius")
    at = 1 + EVENTS["gladius_judgment"][0]

    # the hammer hits an enemy: it stays, and judges the enemies around it
    game = play("gladius", "judgment", ["beacon"])
    game.mob(0, 4, name="victim")
    bystander = game.mob(2, 4, name="bystander")
    outsider = game.mob(0, 9, name="outsider")
    game.cast("judgment")
    landed = lands(at, 4, steps=n["JUDGMENT_SPEED"])
    game.tick(count=landed + N["BEACON_EVERY"] + 1)
    check("beacon: the hammer stays where it landed as a thing of its owner", len(things(game, "weapons.thing")), 1)
    check("beacon: an enemy 2 blocks from it is judged, one 5 blocks from it is not",
          ((game.score("weapons.a.judged", bystander) or 0) >= 1, game.score("weapons.a.judged", outsider) or 0), (True, 0))

    # it stays for 6 s, then it is gone
    game.tick(count=landed + 115 - game.world.tick)
    check("beacon: the hammer is still there just before its 6 s are over", len(things(game, "weapons.thing")), 1)
    game.tick(count=10)
    check("beacon: after 6 s the hammer is gone", len(things(game, "weapons.thing")), 0)

    # a throw that hits nothing: the hammer stays where its flight ended too
    game = play("gladius", "judgment", ["beacon"])
    game.cast("judgment")
    game.tick(count=at + n["JUDGMENT_LIFE"] + 3)
    check("beacon: a hammer that hit nothing stays where it fell", len(things(game, "weapons.thing")), 1)

    # without the node: the hammer leaves nothing behind
    game = play("gladius", "judgment")
    game.mob(0, 4, name="victim")
    game.cast("judgment")
    game.tick(count=lands(at, 4, steps=n["JUDGMENT_SPEED"]) + 2)
    check("without beacon: nothing stays where the hammer landed", len(things(game, "weapons.thing")), 0)


def daybreak():
    n = numbers("gladius")
    mv = numbers("gladius", of="move")
    bolt = PACED["gladius"] * n["WRATH_FACTOR"] // 1000
    blow = B * mv["BLOW_FACTOR"] // 1000
    wrath_at = 1 + EVENTS["gladius_wrath"][0]

    def wrath_swing(nodes, roofed=False, daytime=0):
        game = Game(WEAPON["gladius"], nodes=nodes)
        game.world.roofed = roofed
        game.world.daytime = daytime
        half = game.score("weapons.max_hp") // 2
        game.world.set_score(game.player, "weapons.hp", half)
        game.mob(0, 2, name="front")
        game.cast("avenging_wrath", test=True)
        game.tick(count=wrath_at)
        before = game.score("weapons.hp")
        swing(game)
        return game, game.score("weapons.hp") - before

    # under the open sky by day (the model world's default) the bolt lands twice, and each
    # volley heals its 2% of the max health
    game, healed = wrath_swing(["daybreak"])
    check("daybreak: under the open sky by day a bolt of avenging wrath strikes twice", amounts(game, "front"), [B, bolt, bolt])
    each = game.score("weapons.max_hp") * n["WRATH_HEAL"] * 20 // 2000
    check("daybreak: each volley of bolts heals 2% of the max health", healed, 2 * each)

    # under a roof, or at night, the bolt lands once
    game, _ = wrath_swing(["daybreak"], roofed=True)
    check("daybreak: with no sky above, the bolt strikes once", amounts(game, "front"), [B, bolt])
    game, _ = wrath_swing(["daybreak"], daytime=18000)
    check("daybreak: at night, the bolt strikes once", amounts(game, "front"), [B, bolt])

    # the blow of Crusader Strike is a bolt of light too: its damage lands twice, its heal
    # (of the blow that hit) once
    game = Game(WEAPON["gladius"], nodes=["daybreak", "crusader_strike"])
    half = game.score("weapons.max_hp") // 2
    game.world.set_score(game.player, "weapons.hp", half)
    game.mob(0, 2, name="front")
    for _ in range(4):
        swing(game)
    check("daybreak: the fourth sweep, the blow of light, strikes twice", amounts(game, "front"), [B, B, B, blow, blow])
    check("daybreak: the heal of the blow is not repeated", game.score("weapons.hp") - half, game.score("weapons.max_hp") * mv["BLOW_HEAL"] // 2000)

    game = Game(WEAPON["gladius"], nodes=["daybreak", "crusader_strike"])
    game.world.roofed = True
    game.mob(0, 2, name="front")
    for _ in range(4):
        swing(game)
    check("daybreak: with no sky above, the blow strikes once", amounts(game, "front"), [B, B, B, blow])

    # without the node: one bolt, open sky or not
    game, _ = wrath_swing([])
    check("without daybreak: the bolt strikes once under the open sky", amounts(game, "front"), [B, bolt])


def hallowed_ground():
    n = numbers("gladius")
    at = 1 + EVENTS["gladius_consecrate"][0]
    tick_hit = PACED["gladius"] * n["CONSECRATION_FACTOR"] // 1000

    game = play("gladius", "consecration", ["hallowed_ground"])
    game.mob(0, 2, health=1.0, name="victim")
    outer = game.mob(0, 4.5, name="outer")
    game.mob(0, 6, name="beyond")
    game.cast("consecration")
    game.tick(count=at)
    ground = things(game, "weapons.thing")[0]
    check("hallowed ground: the ground starts with its plain life", game.score("weapons.t.life", ground), n["CONSECRATION_TICKS"])

    # the first once-a-second hit kills the victim on the ground: 2 s more life, 1 block
    # wider, and the enemy at 4.5 blocks is on it now while the one at 6 is not
    game.tick(count=n["CONSECRATION_EVERY"])
    check("hallowed ground: a death on the ground makes it last 2 s longer", game.score("weapons.t.life", ground), n["CONSECRATION_TICKS"] + 40)
    check("hallowed ground: 1 block wider: the enemy at 4.5 blocks takes the ground's hit, the one at 6 does not",
          (amounts(game, "outer"), amounts(game, "beyond")), ([tick_hit], []))

    # the owner standing on the added ring counts as on the ground (the shelter of Consecration)
    move_to(game, 0, 4.5)
    game.tick(count=2)
    check("hallowed ground: the owner at 4.5 blocks still counts as on their ground", (game.score("weapons.a.hallowed") or 0) >= 1, True)

    # the widened ring keeps taking the once-a-second hit while the ground lives on
    game.tick(count=n["CONSECRATION_EVERY"])
    check("hallowed ground: the wider ground goes on hitting its ring", amounts(game, "outer"), [tick_hit, tick_hit])
    del outer

    # without the node: the same death changes nothing
    game = play("gladius", "consecration")
    game.mob(0, 2, health=1.0, name="victim")
    game.mob(0, 4.5, name="outer")
    game.cast("consecration")
    game.tick(count=at)
    ground = things(game, "weapons.thing")[0]
    game.tick(count=2 * n["CONSECRATION_EVERY"] + 2)
    check("without hallowed ground: a death on the ground neither lengthens nor widens it",
          (game.score("weapons.t.life", ground), amounts(game, "outer")), (n["CONSECRATION_TICKS"], []))


def retribution():
    mv = numbers("gladius", of="move")
    gt = mv["GUARD_TAKEN"]
    full = 40 * HEALTH_SCALE // 10
    reduced = full * gt // 1000
    back = reduced * (1000 - gt) // gt * 500 // 1000  # half of what the guard blocked

    def guarded(nodes, right=0, ahead=2, guarding=True):
        game = Game(WEAPON["gladius"], nodes=nodes)
        game.world.set_score(game.player, "weapons.hp", game.score("weapons.max_hp"))
        attacker = game.mob(right, ahead, name="attacker")
        if guarding:
            game.world.set_score(game.player, "weapons.guarding", 2)
        return game, game.hurt(attacker)

    game, lost = guarded(["retribution"])
    check("retribution: the guard still blocks 60% of a hit from the front", lost, reduced)
    check("retribution: half of the damage it blocked is dealt back to the attacker", amounts(game, "attacker"), [back])

    game, lost = guarded(["retribution"], ahead=-2)
    check("retribution: a hit from behind is not blocked and nothing comes back", (lost, amounts(game, "attacker")), (full, []))

    game, lost = guarded(["retribution"], guarding=False)
    check("retribution: with the guard down nothing comes back", (lost, amounts(game, "attacker")), (full, []))

    game, lost = guarded([])
    check("without retribution: the guard blocks but nothing comes back", (lost, amounts(game, "attacker")), (reduced, []))


def selfless():
    mv = numbers("gladius", of="move")

    def blow_heal(nodes):
        game = Game(WEAPON["gladius"], nodes=nodes)
        half = game.score("weapons.max_hp") // 2
        game.world.set_score(game.player, "weapons.hp", half)
        near_ally = game.ally(3, 0)
        far_ally = game.ally(8, 0)
        game.mob(0, 2, name="front")
        for _ in range(4):
            swing(game)
        return game, game.score("weapons.hp") - half, near_ally, far_ally

    game, gained, near_ally, far_ally = blow_heal(["selfless", "crusader_strike"])
    full = game.score("weapons.max_hp") * mv["BLOW_HEAL"] // 2000  # the 4% of Crusader Strike
    check("selfless: the heal of the tree heals the player 40% less", gained, full * 600 // 1000)
    check("selfless: an ally within 6 blocks is healed the same amount, one beyond 6 is not",
          (game.score("weapons.hp", near_ally) - 500, game.score("weapons.hp", far_ally) - 500), (full, 0))

    game, gained, near_ally, far_ally = blow_heal(["crusader_strike"])
    check("without selfless: the player heals the whole amount and nobody shares it",
          (gained, game.score("weapons.hp", near_ally) - 500, game.score("weapons.hp", far_ally) - 500), (full, 0, 0))


CASES = [beacon, daybreak, hallowed_ground, retribution, selfless]
