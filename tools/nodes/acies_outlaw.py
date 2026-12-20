"""The sub effects, the keystone and the passives of the Outlaw style of the Acies tree
(definitions/tree_acies.bolt), played on the model world (tools/check_nodes.py). What is
expected is worked out from the texts of the nodes; the numbers the texts do not give are
read from src/data/weapons/module/nodes/acies_outlaw.bolt (constants()), so tuning them does
not break a case."""
import re
from pathlib import Path

from check_abilities import PACED, EVENTS, PLAIN, WEAPON, numbers, play, swing, named, things
from game.player import Game
from game.report import check, near
from game.world import Entity, snbt

from landryl.abilities import MANA_REGEN, MANA_UNIT, ability_mana

ROOT = Path(__file__).resolve().parents[2]
CRIT = 1500


def constants():
    """The numbers of the Outlaw node module that its texts do not give."""
    text = (ROOT / "src/data/weapons/module/nodes/acies_outlaw.bolt").read_text(encoding="utf-8")
    return {name: float(value) if "." in value else int(value) for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", text, re.M)}


N = constants()


def amounts(game, name):
    return [amount for _, hit, amount in named(game.hits()) if hit == name]


def arrow(game, right, ahead, motion="[0.0d, 0.0d, -1.5d]"):
    """An arrow of the game flying somewhere near the player (the model has no physics: its
    motion is what a command gave it)."""
    entity = Entity("arrow", (game.player.pos[0] - right, game.player.pos[1], game.player.pos[2] + ahead))
    entity.nbt.put("Motion", snbt(motion))
    game.world.entities.append(entity)
    return entity


def scavenger():
    b = PLAIN["acies"]
    # a kill drops a blade; walking over it makes the next ability start with no cooldown
    game = play("acies", "scavenger", ["riposte"])
    prey = game.mob(0, 2, name="prey", health=1.0)
    swing(game)
    blades = things(game, "weapons.thing")
    check("scavenger: one blade is left where the enemy died", [e.type for e in blades], ["minecraft:item_display"])
    near("scavenger: at the enemy's place", blades[0].pos, prey.pos, 0.6)
    check("scavenger: not picked up from afar", game.score("weapons.a.scavenger_ready") or 0, 0)
    game.player.pos = blades[0].pos
    game.tick()
    check("scavenger: walking over the blade picks it up", (game.score("weapons.a.scavenger_ready"), things(game, "weapons.thing")), (1, []))
    game.cast("riposte")
    game.tick(count=16)  # the cast begins once the player is not busy; without the blade the cooldown would still be far from over
    check("scavenger: the next ability starts with its cooldown over",
          (game.score("weapons.cd.acies.riposte"), game.score("weapons.a.scavenger_ready")), (0, 0))
    game.tick(count=40)  # the parry and its move are over
    game.cast("riposte")
    game.tick(count=16)
    check("scavenger: only the next one", (game.score("weapons.cd.acies.riposte") or 0) > 0, True)
    # the blade waits 8 s, then it is gone
    game = play("acies", "scavenger")
    game.mob(0, 2, name="prey", health=1.0)
    swing(game)
    ticks = N["SCAVENGER_TICKS"]
    game.tick(count=ticks + 10)
    check("scavenger: an untouched blade is gone after 8 s", (things(game, "weapons.thing"), game.score("weapons.a.scavenger_ready") or 0), ([], 0))
    # free is no mana too: with a picked blade an ability that costs mana needs and spends none
    game = play("acies", "scavenger", ["shadowstep"])
    game.world.set_score(game.player, "weapons.id.manaRegen", -MANA_REGEN)  # the pool stands still
    game.mob(0, 2, name="prey", health=1.0)
    swing(game)
    game.player.pos = things(game, "weapons.thing")[0].pos
    game.tick()
    game.mob(0, 3, name="target")
    game.world.set_score(game.player, "weapons.mana", 0)
    game.cast("shadowstep", wait=True)
    game.tick(count=3)
    check("scavenger: a picked blade makes an ability that costs mana free: cast with none, and none spent (it has no cooldown to forgive)",
          (game.score("weapons.a.scavenger_ready"), game.score("weapons.cd.acies.shadowstep"), game.score("weapons.mana")), (0, None, 0))

    # without the node nothing drops
    game = Game(WEAPON["acies"])
    game.mob(0, 2, name="prey", health=1.0)
    swing(game)
    check("scavenger: without the node no blade drops", things(game, "weapons.thing"), [])


def return_to_sender():
    # while the parry of Riposte is up, the game's projectiles from the front are sent back
    game = play("acies", "return_to_sender", ["riposte"])
    front = arrow(game, 0, 4)
    behind = arrow(game, 0, -4, "[0.0d, 0.0d, 1.5d]")
    friendly = arrow(game, 0.8, 3)
    friendly.origin = game.ally(8, 8)
    game.cast("riposte")
    game.tick(count=2)
    check("return to sender: the arrow from the front flies back where it came from", Game.motion(front), (0.0, 0.0, 1.5))
    check("return to sender: its owner is now the player, so it hurts who shot it",
          str(front.nbt.get("Owner").toString()).replace(" ", ""), f"[I;{game.player.number},0,0,0]")
    game.tick()
    check("return to sender: sent back once, not every tick", Game.motion(front), (0.0, 0.0, 1.5))
    check("return to sender: an arrow behind the player is left alone", (Game.motion(behind), behind.nbt.contains("Owner")), ((0.0, 0.0, 1.5), False))
    check("return to sender: an arrow a player shot is left alone", (Game.motion(friendly), friendly.nbt.contains("Owner")), ((0.0, 0.0, -1.5), False))
    game.tick(count=40)  # the parry is over
    late = arrow(game, 0, 4)
    game.tick(count=2)
    check("return to sender: nothing is sent back once the parry is over", Game.motion(late), (0.0, 0.0, -1.5))
    # without the node the parry does not touch projectiles
    game = Game(WEAPON["acies"], nodes=["riposte"])
    front = arrow(game, 0, 4)
    game.cast("riposte")
    game.tick(count=2)
    check("return to sender: without the node the arrow flies on", (Game.motion(front), front.nbt.contains("Owner")), ((0.0, 0.0, -1.5), False))


def footwork():
    b = PLAIN["acies"]
    per_level = int(N["FOOTWORK_PER_LEVEL"])
    for level in (1, 2):
        game = play("acies", "footwork")
        game.world.set_score(game.player, "weapons.node.acies.footwork", level)
        game.mob(0, 2.5, name="front")
        game.tick(count=2)  # the tracking settles while the player stands
        game.tick(hold=True)
        for step in range(1, 13):  # a step sideways every tick of the attack: the player is moving
            game.player.pos = (0.5 + 0.03 * step, 64.0, 0.5)
            game.tick()
        check(f"footwork at level {level}: +{5 * level}% while moving", amounts(game, "front")[:1], [b * (1000 + per_level * level) // 1000])
    game = play("acies", "footwork")
    game.world.set_score(game.player, "weapons.node.acies.footwork", 2)
    game.mob(0, 2.5, name="front")
    game.tick(count=2)
    swing(game)
    check("footwork: standing still the hit is plain", amounts(game, "front")[:1], [b])
    game = Game(WEAPON["acies"])
    game.mob(0, 2.5, name="front")
    game.tick(hold=True)
    for step in range(1, 13):
        game.player.pos = (0.5 + 0.03 * step, 64.0, 0.5)
        game.tick()
    check("footwork: without the node moving changes nothing", amounts(game, "front")[:1], [b])


def back_to_the_wall():
    b = PLAIN["acies"]
    braced = ("minecraft:knockback_resistance", "weapons:back_to_the_wall")
    game = play("acies", "back_to_the_wall")
    game.mob(0, 2, name="front")
    game.tick()
    check("back to the wall: in the open, nothing holds the player", braced in game.player.modifiers, False)
    swing(game)
    check("back to the wall: in the open the hit is plain", amounts(game, "front")[:1], [b])
    game.world.solid.add((0, 64, -1))  # a wall right behind the player
    game.tick()
    check("back to the wall: with the wall there the player cannot be pushed", braced in game.player.modifiers, True)
    swing(game)
    check("back to the wall: and deals 20% more", amounts(game, "front")[-1], b * (1000 + int(N["WALL_MORE"])) // 1000)
    game.world.solid.discard((0, 64, -1))
    game.tick()
    check("back to the wall: gone with the wall", braced in game.player.modifiers, False)
    swing(game)
    check("back to the wall: the hit is plain again", amounts(game, "front")[-1], b)
    # the hold does not linger when the weapon is put away
    game = play("acies", "back_to_the_wall")
    game.world.solid.add((0, 64, -1))
    game.tick()
    game.player.items.pop("hotbar.0")
    game.check()
    game.tick()
    check("back to the wall: putting the weapon away frees the player", braced in game.player.modifiers, False)
    # without the node the wall does nothing
    game = Game(WEAPON["acies"])
    game.mob(0, 2, name="front")
    game.world.solid.add((0, 64, -1))
    game.tick()
    swing(game)
    check("back to the wall: without the node the wall changes nothing", (braced in game.player.modifiers, amounts(game, "front")[:1]), (False, [b]))


def wall_ahead(game, z):
    for x in range(-3, 4):
        for y in (64, 65, 66):
            game.world.solid.add((x, y, z))


def ricochet():
    b, n = PACED["acies"], numbers("acies")
    thrown = 1 + EVENTS["acies_fan"][0]
    # a wall 4 blocks ahead: the middle knife comes back and hits the enemy behind the player
    game = play("acies", "ricochet", ["fan_of_knives"])
    wall_ahead(game, 4)
    game.mob(0, -3.5, name="behind")
    game.cast("fan_of_knives")
    game.tick(count=thrown + 8)
    check("ricochet: the knife bounces off the wall and keeps its 80%", amounts(game, "behind"), [b * 800 // 1000])
    game.tick(count=8)
    check("ricochet: the other knives expire in the air, nothing is left flying", [e for e in game.world.entities if "weapons.projectile" in e.tags], [])
    # two walls: a knife bounces once, the second wall stops it
    game = play("acies", "ricochet", ["fan_of_knives"])
    wall_ahead(game, 4)
    wall_ahead(game, -6)
    game.cast("fan_of_knives")
    game.tick(count=thrown + 8)
    yaws = sorted(round(e.rot[0]) for e in game.world.entities if "weapons.projectile" in e.tags)
    check("ricochet: once: the knives that reached the second wall stopped there, the outermost mirrored ones still fly",
          (180 in yaws or -180 in yaws or 168 in yaws or -168 in yaws, yaws), (False, [-156, 156]))
    # a floor bounce: thrown downwards, the knives turn their pitch around and fly on
    game = play("acies", "ricochet", ["fan_of_knives"])
    game.player.rot = (0.0, 35.0)
    game.cast("fan_of_knives")
    game.tick(count=thrown + 5)
    pitches = [e.rot[1] for e in game.world.entities if "weapons.projectile" in e.tags]
    check("ricochet: five knives bounce off the floor", len(pitches), 5)
    near("ricochet: their flight turned around the floor's face", pitches, [-35.0] * 5)
    # without the node the knives stop in the wall and in the floor
    game = play("acies", "fan_of_knives")
    wall_ahead(game, 4)
    game.mob(0, -3.5, name="behind")
    game.cast("fan_of_knives")
    game.tick(count=thrown + 8)
    check("ricochet: without the node the wall stops every knife",
          (amounts(game, "behind"), [e for e in game.world.entities if "weapons.projectile" in e.tags]), ([], []))
    game = play("acies", "fan_of_knives")
    game.player.rot = (0.0, 35.0)
    game.cast("fan_of_knives")
    game.tick(count=thrown + 5)
    check("ricochet: without the node the floor stops them", [e for e in game.world.entities if "weapons.projectile" in e.tags], [])


def lucky_coin():
    # 5% chance per level that an ability costs nothing as it starts: its cooldown is set
    # back to 0, or its mana comes back; played many times, the share of forgiven costs sits
    # near the chance (seeded world)
    trials = 160
    for level, low, high in ((1, 1, 20), (2, 5, 32)):
        game = play("acies", "lucky_coin", ["puncture"])
        game.world.set_score(game.player, "weapons.node.acies.lucky_coin", level)
        freed = 0
        for _ in range(trials):
            game.cast("puncture")
            game.tick(count=16)  # the move is over and the cast has begun; a kept cooldown is still far from over
            if (game.score("weapons.cd.acies.puncture") or 0) == 0:
                freed += 1
        check(f"lucky coin at level {level}: around {5 * level}% of {trials} casts start with no cooldown (got {freed})", low <= freed <= high, True)

    # an ability that costs mana has no cooldown to forgive: its mana comes back instead
    game = play("acies", "lucky_coin", ["shadowstep"])
    game.world.set_score(game.player, "weapons.node.acies.lucky_coin", 2)
    game.world.set_score(game.player, "weapons.id.manaRegen", -MANA_REGEN)  # the pool stands still
    game.mob(0, 3, name="front")
    full_pool = game.score("weapons.mana_max") * MANA_UNIT
    cost = ability_mana("acies", "shadowstep", 4) * MANA_UNIT
    freed = 0
    spells = 120
    for _ in range(spells):
        game.cast("shadowstep")  # the guard of the last cast is cleared, the pool refilled
        game.tick(count=3)
        if game.score("weapons.mana") == full_pool:
            freed += 1
        elif game.score("weapons.mana") != full_pool - cost:
            check("lucky coin: a spell pays its whole mana or none", game.score("weapons.mana"), (full_pool, full_pool - cost))
    check(f"lucky coin: around 10% of {spells} spells cost nothing: the mana comes back (got {freed})", 2 <= freed <= 30, True)
    game = Game(WEAPON["acies"], nodes=["puncture"])
    freed = 0
    for _ in range(40):
        game.cast("puncture")
        game.tick(count=16)
        if (game.score("weapons.cd.acies.puncture") or 0) == 0:
            freed += 1
    check("lucky coin: without the node every cast starts its cooldown", freed, 0)


def gambler_s_luck():
    b = PLAIN["acies"]
    low, high = int(N["GAMBLE_LOW"]), int(N["GAMBLE_HIGH"])
    game = play("acies", "gambler_s_luck")
    game.mob(0, 2.5, name="front")
    for _ in range(12):
        swing(game)
    rolls = amounts(game, "front")
    check("gambler's luck: twelve hits landed", len(rolls), 12)
    check("gambler's luck: each deals between 60% and 160% of its damage",
          all(b * low // 1000 <= roll <= b * high // 1000 for roll in rolls), True)
    check("gambler's luck: at random, not one fixed share", len(set(rolls)) > 1, True)
    game = Game(WEAPON["acies"])
    game.mob(0, 2.5, name="front")
    for _ in range(4):
        swing(game)
    check("gambler's luck: without the node every hit is the plain one", amounts(game, "front"), [b] * 4)


CASES = [scavenger, return_to_sender, footwork, back_to_the_wall, ricochet, lucky_coin, gambler_s_luck]
