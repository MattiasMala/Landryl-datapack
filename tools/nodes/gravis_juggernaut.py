"""The sub effects and the keystone of the Juggernaut style of the Gravis tree
(definitions/tree_gravis.bolt), played on the model world: what each node's text says,
with its numbers, and that nothing changes without the node."""
import re

from check_abilities import PACED, PLAIN, ROOT, WEAPON, amounts, move_to, named, numbers, play, swing
from game.player import Game
from game.report import check
from game.world import Entity, snbt


def node_numbers():
    """The constants of the style's module (the numbers the texts do not give)."""
    text = (ROOT / "src/data/weapons/module/nodes/gravis_juggernaut.bolt").read_text(encoding="utf-8")
    return {name: float(value) if "." in value else int(value) for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", text, re.M)}


def plain_game():
    """A game without any node bought, the player at full health."""
    game = Game(WEAPON["gravis"])
    game.world.set_score(game.player, "weapons.hp", game.score("weapons.max_hp"))
    return game


def arrow_at(game, ahead, motion_z, owner=None):
    """An arrow of the game `ahead` blocks in front of the player, flying along z."""
    arrow = Entity("arrow", (0.5, 64.5, 0.5 + ahead))
    arrow.nbt.put("Motion", snbt(f"[0.0d, 0.0d, {motion_z}d]"))
    if owner is not None:
        arrow.nbt.put("Owner", snbt(f"[I; {owner.number}, 0, 0, 0]"))
    game.world.entities.append(arrow)
    return arrow


def battering_ram():
    b = PACED["gravis"]
    nn = node_numbers()
    for with_node in (True, False):
        game = play("gravis", "bull_rush", nodes=["battering_ram"] if with_node else [])
        game.mob(0, 3, name="carried")
        game.mob(2.5, 8.5, name="near the wall")
        game.mob(0, -5, name="far behind")
        # a wall across the charge at z = 8, two blocks tall
        for wall_x in (-1, 0, 1, 2):
            for wall_y in (64, 65):
                game.world.solid.add((wall_x, wall_y, 8))
        game.cast("bull_rush")
        game.tick()
        for step in range(1, 8):  # the charge: a block a tick, stopped by the wall
            move_to(game, 0, min(step, 7))
            game.tick()
        game.tick(count=6)
        if with_node:
            check("battering ram: the enemies the charge carries into the wall take 150% more",
                  amounts(game, "carried"), [b * 1300 // 1000, b * 1500 // 1000])
            check("battering ram: the wall shakes: 50% to the enemies within 3 blocks of it",
                  amounts(game, "near the wall"), [b * 500 // 1000])
            check("battering ram: nothing to who is far from the wall", amounts(game, "far behind"), [])
            check("battering ram: one wall, one slam", game.score("weapons.a.battering_ram"), 1)
        else:
            check("battering ram: without the node, only the charge's 130%",
                  (amounts(game, "carried"), amounts(game, "near the wall")), ([b * 1300 // 1000], []))


def deflect():
    game = play("gravis", "brace", nodes=["deflect"])
    shooter = game.mob(0, 10, name="shooter")
    front = arrow_at(game, 2, -1.2, owner=shooter)
    behind = arrow_at(game, -2, 1.0, owner=shooter)
    game.cast("brace")
    game.tick()
    check("deflect: a projectile from the front while bracing is turned around", Game.motion(front), (0.0, 0.0, 1.2))
    check("deflect: its owner is now the player: it can hit who shot it",
          str(front.nbt.get("Owner").toString()).replace(" ", ""), f"[I;{game.player.number},0,0,0]")
    check("deflect: a projectile from behind is let be", Game.motion(behind), (0.0, 0.0, 1.0))
    game.tick(count=4)
    check("deflect: turned around once, not again every tick", Game.motion(front), (0.0, 0.0, 1.2))

    game = play("gravis", "brace", nodes=["deflect"])
    untouched = arrow_at(game, 2, -1.2)
    game.tick(count=3)
    check("deflect: no brace up, no deflection", Game.motion(untouched), (0.0, 0.0, -1.2))

    game = play("gravis", "brace")
    untouched = arrow_at(game, 2, -1.2)
    game.cast("brace")
    game.tick(count=3)
    check("deflect: without the node the projectile flies on", Game.motion(untouched), (0.0, 0.0, -1.2))


def passage(game):
    """A passage 3 blocks wide along z: walls two blocks to each side of the player."""
    for wall_z in range(-2, 5):
        for wall_y in (64, 65):
            game.world.solid.add((2, wall_y, wall_z))
            game.world.solid.add((-2, wall_y, wall_z))


def arch(game):
    """A low arch across the passage at head height: the rays of the plain swing stop at it."""
    for arch_x in (-1, 0, 1):
        game.world.solid.add((arch_x, 65, 2))


def choke_point():
    b = PLAIN["gravis"]
    game = play("gravis", "choke_point")
    passage(game)
    arch(game)
    biter = game.mob(0, 1.2, name="in the cone")
    game.mob(0, 2.7, name="past the arch")  # in front, within reach, hidden from the swing's rays
    game.mob(0, -2, name="behind")
    check("choke point: 20% less damage taken in the passage", game.hurt(biter), 80)
    swing(game)
    check("choke point: the swing fills the passage wall to wall, never behind",
          sorted((name, amount) for _, name, amount in named(game.hits())),
          [("in the cone", b), ("past the arch", b)])

    game = play("gravis", "choke_point")  # the node without a passage
    biter = game.mob(0, 1.2, name="in the cone")
    check("choke point: in the open, the full damage", game.hurt(biter), 100)

    game = plain_game()  # the passage without the node
    passage(game)
    arch(game)
    biter = game.mob(0, 1.2, name="in the cone")
    game.mob(0, 2.7, name="past the arch")
    check("choke point: without the node, the full damage", game.hurt(biter), 100)
    swing(game)
    check("choke point: without the node, the swing stops at the arch", [name for _, name, _ in named(game.hits())], ["in the cone"])


def living_fortress():
    b = PLAIN["gravis"]
    game = play("gravis", "living_fortress")
    front = game.mob(0, 2, name="front")
    check("living fortress: 20% less damage taken", game.hurt(front), 80)
    swing(game)
    check("living fortress: 15% less damage dealt", amounts(game, "front"), [b * 850 // 1000])

    game = plain_game()
    front = game.mob(0, 2, name="front")
    check("living fortress: without the node, the full damage taken", game.hurt(front), 100)
    swing(game)
    check("living fortress: without the node, the whole hit dealt", amounts(game, "front"), [b])


def spiked_armour():
    b = PACED["gravis"]
    game = play("gravis", "spiked_armour")
    biter = game.mob(0, 1.5, name="biter")
    check("spiked armour: the melee blow still lands in full", game.hurt(biter), 100)
    check("spiked armour: who dealt it takes 30% of the weapon's damage", amounts(game, "biter"), [b * 300 // 1000])
    game.world.set_score(game.player, "weapons.hit.projectile", 1)
    game.hurt(biter)
    check("spiked armour: a projectile is not a melee blow", amounts(game, "biter"), [b * 300 // 1000])
    game.world.set_score(game.player, "weapons.hit.projectile", 0)
    game.hurt(biter)
    check("spiked armour: another melee blow, another sting", amounts(game, "biter"), [b * 300 // 1000] * 2)

    game = plain_game()
    biter = game.mob(0, 1.5, name="biter")
    game.hurt(biter)
    check("spiked armour: without the node, nothing bites back", amounts(game, "biter"), [])


CASES = [battering_ram, deflect, choke_point, living_fortress, spiked_armour]
