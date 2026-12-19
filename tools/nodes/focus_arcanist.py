"""The sub effects of the Arcanist style of the Focus tree (definitions/tree_focus.bolt),
played on the model world (tools/check_nodes.py). What is expected is worked out from the
texts of the nodes; the numbers the texts do not give are read from
src/data/weapons/module/nodes/focus_arcanist.bolt (constants()) and from the ability and
attack files (check_abilities.numbers), so tuning them does not break a case."""
import re
from pathlib import Path

from check_abilities import EVENTS, PLAIN, WEAPON, move_to, named, numbers, play, swing, things
from game.player import Game
from game.report import check, near
from game.world import Entity

from landryl.abilities import MANA_REGEN, MANA_UNIT
from landryl.combat import HEALTH_SCALE

ROOT = Path(__file__).resolve().parents[2]


def constants():
    """The numbers of the Arcanist node module that its texts do not give."""
    text = (ROOT / "src/data/weapons/module/nodes/focus_arcanist.bolt").read_text(encoding="utf-8")
    return {name: float(value) if "." in value else int(value) for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", text, re.M)}


N = constants()


def amounts(game, name):
    return [amount for _, hit, amount in named(game.hits()) if hit == name]


def wall(game, z, block):
    """A wall of a block across the player's view, 3 blocks tall."""
    for x in range(-3, 4):
        for y in (64, 65, 66):
            game.world.blocks[(x, y, z)] = block


def arrow(game, pos, shooter=None):
    """An arrow of the game standing somewhere (the model has no physics)."""
    entity = Entity("arrow", pos)
    if shooter is not None:
        entity.origin = shooter
    game.world.entities.append(entity)
    return entity


def leyline():
    # standing still for 2 s opens a circle; standing in it the spells reach 20% farther
    # and the player gains 3 mana a second
    game = play("focus", "leyline")
    game.world.set_score(game.player, "weapons.id.manaRegen", -MANA_REGEN)  # only the circle gives
    game.world.set_score(game.player, "weapons.mana", 0)
    game.tick(count=40)  # the first tick cannot compare with a tick before it: the count starts on the second
    check("leyline: no circle before 2 s of standing still", (things(game, "weapons.node.leyline"), game.score("weapons.range_more") or 0), ([], 0))
    game.tick(count=2)
    circles = things(game, "weapons.node.leyline")
    check("leyline: standing still for 2 s opens one circle", len(circles), 1)
    near("leyline: under the player", circles[0].pos, game.player.pos, 1.2)
    check("leyline: in it the spells reach 20% farther (weapons.range_more, every tick)", game.score("weapons.range_more"), 20)
    game.tick(count=10)
    check("leyline: standing on in it opens no second circle", len(things(game, "weapons.node.leyline")), 1)
    gathered = game.score("weapons.mana")
    game.tick(count=20)
    check(f"leyline: standing in the circle gives {N['LEYLINE_MANA']} mana a second, a share every tick",
          (gathered > 0, game.score("weapons.mana") - gathered), (True, N["LEYLINE_MANA"] * MANA_UNIT))
    move_to(game, 0, N["LEYLINE_RADIUS"] + 2)
    game.tick(count=2)
    gathered = game.score("weapons.mana")
    game.tick(count=10)
    check("leyline: the circle goes when the player leaves it, and gives no more",
          (things(game, "weapons.node.leyline"), game.score("weapons.range_more"), game.score("weapons.mana") - gathered), ([], 0, 0))
    game = play("focus", "displacement")  # a Focus player without the node
    game.tick(count=50)
    check("leyline: without the node standing still opens nothing", (things(game, "weapons.node.leyline"), game.score("weapons.range_more") or 0), ([], 0))


def mind_over_matter():
    # 30% of a hit on the player is paid by mana first: a point of mana pays as much damage
    # as the base health of the level holds for each point of its base mana (level 1: one)
    def hurt_game(nodes):
        made = play("focus", "mind_over_matter") if nodes else Game(WEAPON["focus"])
        made.world.set_score(made.player, "weapons.id.manaRegen", -MANA_REGEN)
        made.world.set_score(made.player, "weapons.hp", made.score("weapons.max_hp"))
        return made, made.mob(0, 3, name="raider")

    game, raider = hurt_game(["mind_over_matter"])
    per_hp = game.score("weapons.a.mana_per_hp")
    check("mind over matter: at level 1 a point of mana pays one point of damage", per_hp, MANA_UNIT)
    damage = 40 * HEALTH_SCALE // 10  # a vanilla hit of 4 HP, no reductions
    share = damage * N["MOM_SHARE"] // 100
    before = game.score("weapons.mana")
    lost = game.hurt(raider, 40)
    check(f"mind over matter: {N['MOM_SHARE']}% of the hit is paid by mana first",
          (lost, before - game.score("weapons.mana")), (damage - share, share * per_hp))

    # less mana than the share asks for: all of it pays what it can, the rest stays on the health
    game, raider = hurt_game(["mind_over_matter"])
    game.world.set_score(game.player, "weapons.mana", (share - 10) * per_hp)
    lost = game.hurt(raider, 40)
    check("mind over matter: what the mana cannot pay is taken from the health",
          (lost, game.score("weapons.mana")), (damage - share + 10, 0))

    # no mana left: the whole hit lands on the health
    game, raider = hurt_game(["mind_over_matter"])
    game.world.set_score(game.player, "weapons.mana", 0)
    check("mind over matter: with no mana the whole hit lands", game.hurt(raider, 40), damage)

    # without the node the mana is never touched
    game, raider = hurt_game([])
    before = game.score("weapons.mana")
    check("mind over matter: without the node nothing changes", (game.hurt(raider, 40), game.score("weapons.mana")), (damage, before))


def displacement():
    # looking at an enemy, Blink swaps the player's place with it instead of teleporting
    game = play("focus", "displacement", ["blink"])
    mark = game.mob(0, 5, name="mark")
    there = mark.pos
    here = game.player.pos
    game.cast("blink")
    game.tick(count=2)
    near("displacement: the player stands where the enemy stood", game.player.pos, there, 0.3)
    near("displacement: the enemy stands where the player stood", mark.pos, here, 0.3)
    images = [e for e in things(game, "weapons.thing") if e.type == "minecraft:mannequin"]
    check("displacement: the image of Blink still stays behind", len(images), 1)
    near("displacement: at the player's old place", images[0].pos, here, 0.3)
    # with the node but nobody on the view, Blink teleports as written
    game = play("focus", "displacement", ["blink"])
    game.cast("blink")
    game.tick(count=2)
    check("displacement: with nobody on the view Blink teleports the player ahead", game.player.pos[2] > 9, True)
    # a fence between the player and the enemy: no body could go to it (weapons:move/way), so
    # there is no swap, and Blink's own teleport stops at the fence
    game = play("focus", "displacement", ["blink"])
    mark = game.mob(0, 5, name="mark")
    for fence_x in range(-2, 3):
        game.world.blocks[(fence_x, 64, 3)] = "minecraft:oak_fence"
    game.cast("blink")
    game.tick(count=2)
    check("displacement: with no free way to the enemy there is no swap", mark.pos, (0.5, 64.0, 5.5))
    near("displacement: and Blink itself lands before the fence", game.player.pos, (0.5, 64.0, 2.5))
    # without the node Blink goes through the enemy and teleports
    game = play("focus", "blink")
    mark = game.mob(0, 5, name="mark")
    game.cast("blink")
    game.tick(count=2)
    check("displacement: without the node Blink teleports past the enemy, which stays", (game.player.pos[2] > 9, mark.pos), (True, (0.5, 64.0, 5.5)))


def refraction():
    b = PLAIN["focus"]
    n = numbers("focus")
    # --- the beam: it ends on glass, and bounces once to the enemy nearest to that point
    game = play("focus", "refraction", ["wand_beam"])
    wall(game, 5, "minecraft:glass")
    game.mob(0, 2, name="front")
    game.mob(0, 6, name="behind")
    swing(game)
    front, behind = amounts(game, "front"), amounts(game, "behind")
    check("refraction: the beam hits the enemy in front of the glass", len(front) >= 1, True)
    check("refraction: and bounces off the glass to the enemy nearest to it, for the same hit", behind[:1], front[:1])
    check("refraction: once a beam", len(behind) <= len(front), True)
    game = play("focus", "wand_beam")  # without the node
    wall(game, 5, "minecraft:glass")
    game.mob(0, 2, name="front")
    game.mob(0, 6, name="behind")
    swing(game)
    check("refraction: without the node the glass only ends the beam", (len(amounts(game, "front")) >= 1, amounts(game, "behind")), (True, []))
    # --- the missiles: one bounce off glass, towards the nearest enemy (here: behind the player)
    game = play("focus", "refraction", ["arcane_missiles"])
    wall(game, 5, "minecraft:glass")
    game.mob(0, -3.5, name="behind")
    game.cast("arcane_missiles")
    game.tick(count=20)
    check("refraction: a missile bounces off the glass to the nearest enemy and keeps its 35%", amounts(game, "behind")[:1], [b * n["MISSILES_FACTOR"] // 1000])
    # off water too
    game = play("focus", "refraction", ["arcane_missiles"])
    wall(game, 5, "minecraft:water")
    game.mob(0, -3.5, name="behind")
    game.cast("arcane_missiles")
    game.tick(count=20)
    check("refraction: a missile bounces off water too", amounts(game, "behind")[:1], [b * n["MISSILES_FACTOR"] // 1000])
    game = play("focus", "arcane_missiles")  # without the node
    wall(game, 5, "minecraft:glass")
    game.mob(0, -3.5, name="behind")
    game.cast("arcane_missiles")
    game.tick(count=20)
    check("refraction: without the node the glass stops every missile", amounts(game, "behind"), [])


def spell_eater():
    # the orb swallows the projectiles of the game that fly into it, and grows with each one
    game = play("focus", "spell_eater", ["arcane_orb"])
    game.cast("arcane_orb")
    game.tick(count=1 + EVENTS["focus_orb"][0] + 1)
    orbs = things(game, "weapons.thing")
    check("spell eater: the orb flies", len(orbs), 1)
    orb = orbs[0]
    look = str(orb.nbt.get("transformation"))
    eaten = arrow(game, orb.pos)
    mine = arrow(game, orb.pos, shooter=game.player)
    game.tick()
    check("spell eater: an arrow of the game that flies into the orb is swallowed", eaten in game.world.entities, False)
    check("spell eater: an arrow a player shot is left alone (the test of Sanctuary)", mine in game.world.entities, True)
    check("spell eater: the orb counts what it swallowed", game.world.score(orb, "weapons.a.spell_eater_count"), 1)
    grown = str(orb.nbt.get("transformation"))
    check("spell eater: and grows on screen with it", grown != look, True)
    arrow(game, orb.pos)
    game.tick()
    check("spell eater: it grows with each one", (game.world.score(orb, "weapons.a.spell_eater_count"), str(orb.nbt.get("transformation")) != grown), (2, True))
    game = play("focus", "arcane_orb")  # without the node
    game.cast("arcane_orb")
    game.tick(count=1 + EVENTS["focus_orb"][0] + 1)
    orb = things(game, "weapons.thing")[0]
    spared = arrow(game, orb.pos)
    game.tick()
    check("spell eater: without the node the orb swallows nothing", (spared in game.world.entities, game.world.score(orb, "weapons.a.spell_eater_count") or 0), (True, 0))


CASES = [leyline, mind_over_matter, displacement, refraction, spell_eater]
