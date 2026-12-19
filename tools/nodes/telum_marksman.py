"""The nodes of the Marksman style of the Telum tree, played on the model world
(tools/check_nodes.py). What each should do comes from its text in
definitions/tree_telum.bolt; the numbers the texts do not give are read from the
constants of src/data/weapons/module/nodes/telum_marksman.bolt."""
import re
from pathlib import Path

from check_abilities import PLAIN, WEAPON, amounts, swing, things
from game.player import Game
from game.report import check

from landryl.combat import PROJECTILE_STEP

MODULE = Path(__file__).resolve().parents[2] / "src/data/weapons/module/nodes/telum_marksman.bolt"
N = {name: float(value) if "." in value else int(value)
     for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", MODULE.read_text(encoding="utf-8"), re.M)}


def shot_at(nodes, ahead=8, raise_to=None):
    """A game whose archer shoots one arrow at an enemy `ahead` blocks in front; `raise_to`:
    the archer steps up to that height while the arrow flies (the model has no physics)."""
    game = Game(WEAPON["telum"], nodes=nodes)
    game.mob(0, ahead, name="prey")
    game.tick(hold=True)
    if raise_to is not None:
        game.player.pos = (0.5, raise_to, 0.5)
    game.tick(count=12)
    return game


def high_ground():
    b = int(N["HIGH_BLOCK"])
    # "+8% damage for each block you stand above your target, up to 40%."
    game = shot_at(["high_ground"], raise_to=67.0)
    check("high ground: 3 blocks above the target, the hit gains 3 x 8%",
          amounts(game, "prey"), [PLAIN["telum"] * (1000 + 3 * b) // 1000])
    game = shot_at(["high_ground"], raise_to=84.0)
    check("high ground: 20 blocks above, the gain stops at 40%",
          amounts(game, "prey"), [PLAIN["telum"] * (1000 + N["HIGH_CAP"]) // 1000])
    game = shot_at([], raise_to=67.0)
    check("high ground: without the node height weighs nothing", amounts(game, "prey"), [PLAIN["telum"]])


def long_shot():
    # "An arrow gains 5% damage for every 5 blocks it flies, up to 50%."
    # the enemy 8 blocks ahead: the arrow flies between 5 and 10 blocks, one 5% step
    game = shot_at(["long_shot"])
    check("long shot: an arrow that flew between 5 and 10 blocks gains one 5% step",
          amounts(game, "prey"), [PLAIN["telum"] * (1000 + N["LONG_GAIN"]) // 1000])
    # an arrow whose counted flight is huge: the gain stops at 50%
    game = Game(WEAPON["telum"], nodes=["long_shot"])
    game.mob(0, 8, name="prey")
    game.tick(hold=True)
    arrow = [e for e in game.world.entities if "weapons.projectile" in e.tags][0]
    game.world.set_score(arrow, "weapons.p.steps", round(100 / PROJECTILE_STEP))
    game.tick(count=12)
    check("long shot: the gain stops at 50%",
          amounts(game, "prey"), [PLAIN["telum"] * (1000 + N["LONG_CAP"]) // 1000])
    game = shot_at([])
    check("long shot: without the node the flight weighs nothing", amounts(game, "prey"), [PLAIN["telum"]])


def one_shot():
    b = PLAIN["telum"]
    # "Your first arrow on an enemy at full health deals double damage. Arrows on wounded
    #  enemies deal 10% less."
    game = Game(WEAPON["telum"], nodes=["one_shot"])
    game.mob(0, 5, name="prey")
    swing(game)
    swing(game)
    check("one shot: double on the whole enemy, then a tenth less on the wounded one",
          amounts(game, "prey"), [b * N["ONE_FULL"] // 1000, b * N["ONE_LESS"] // 1000])
    game = Game(WEAPON["telum"])
    game.mob(0, 5, name="prey")
    swing(game)
    swing(game)
    check("one shot: without the node both arrows are plain", amounts(game, "prey"), [b, b])


def clear_line():
    # "Your arrows fly through leaves, vines, fences and bars."
    def walled(nodes, block):
        game = Game(WEAPON["telum"], nodes=nodes)
        for wall_y in (64, 65, 66):
            game.world.blocks[(0, wall_y, 5)] = block
        game.mob(0, 9, name="prey")
        swing(game)
        return game

    game = walled(["clear_line"], "minecraft:oak_leaves")
    check("clear line: the arrow flies through leaves and still hits", amounts(game, "prey"), [PLAIN["telum"]])
    game = walled(["clear_line"], "minecraft:oak_fence")
    check("clear line: through a fence too", amounts(game, "prey"), [PLAIN["telum"]])
    game = walled(["clear_line"], "minecraft:stone")
    check("clear line: a stone wall still stops it", amounts(game, "prey"), [])
    game = walled([], "minecraft:oak_leaves")
    check("clear line: without the node the leaves stop the arrow", amounts(game, "prey"), [])


def pin():
    b = PLAIN["telum"]
    # "An arrow that kills carries the body along and pins it to the first wall. Enemies
    #  in its way take 80% damage."
    def killing(nodes):
        game = Game(WEAPON["telum"], nodes=nodes)
        victim = game.mob(0, 5, name="victim")
        victim.health = victim.max_health = 1.0  # the arrow kills it
        game.mob(0, 8, name="way")
        game.mob(0, 16, name="behind")
        for wall_y in (64, 65, 66, 67):
            game.world.blocks[(0, wall_y, 12)] = "minecraft:stone"
        swing(game)
        game.tick(count=int(N["PIN_TICKS"]) + 2)
        return game, victim

    game, victim = killing(["pin"])
    check("pin: the enemy in the carry's way takes 80% of the archer's hit",
          amounts(game, "way"), [b * N["PIN_FACTOR"] // 1000])
    motion = game.motion(victim)
    check("pin: the body is thrown along the arrow's line",
          (motion is not None and motion[2] > 0), True)
    check("pin: the carry stops at the first wall and is gone",
          (amounts(game, "behind"), things(game, "weapons.pin")), ([], []))
    game, victim = killing([])
    check("pin: without the node the kill carries nothing",
          (amounts(game, "way"), things(game, "weapons.pin"), game.motion(victim)), ([], [], None))


CASES = [high_ground, long_shot, one_shot, clear_line, pin]
