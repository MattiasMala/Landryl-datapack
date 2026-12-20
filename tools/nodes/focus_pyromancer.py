"""The nodes of the Pyromancer style of the Focus tree, played on the model world
(src/data/weapons/module/nodes/focus_pyromancer.bolt). What is expected is worked out from
the texts of the nodes (definitions/tree_focus.bolt); the numbers the texts do not give are
read from the ability file (numbers) and from the constants of the style's module (N)."""
import re
from pathlib import Path

from check_abilities import PLAIN, WEAPON, amounts, numbers, play, swing, things
from game.report import check

MODULE = Path(__file__).resolve().parents[2] / "src/data/weapons/module/nodes/focus_pyromancer.bolt"
# the constants of the style's module (the numbers of the texts, and the choices to tune)
N = {name: float(value) if "." in value else int(value)
     for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", MODULE.read_text(encoding="utf-8"), re.M)}

BURNING = "weapons.a.burning"


def walled(nodes):
    """A game with Flame Wall and more nodes: the wall raised ahead, one enemy in it (it
    burns), one 1.8 blocks behind it (out of the wall), one further still."""
    game = play("focus", "flame_wall", nodes=nodes)
    first = game.mob(0, 3.4, name="first")
    near = game.mob(0, 5.2, name="near")
    far = game.mob(0, 8.0, name="far")
    game.cast("flame_wall")
    return game, first, near, far


def wildfire():
    b, a = PLAIN["focus"], numbers("focus")
    game, first, near, far = walled(["wildfire"])
    game.tick(count=30)
    check("wildfire: the enemy in the wall burns", (game.score(BURNING, first) or 0) > 0, True)
    check("wildfire: the enemy within 2 blocks of it catches fire", (game.score(BURNING, near) or 0) > 0, True)
    check("wildfire: the enemy 2.8 blocks further does not", game.score(BURNING, far) or 0, 0)
    game.tick(count=30)
    burn = b * a["BURN_FACTOR"] // 1000
    check("wildfire: the spread fire deals the burn of the wall each second", burn in amounts(game, "near"), True)

    game, first, near, far = walled([])
    game.tick(count=60)
    check("wildfire: without the node the fire does not spread", (game.score(BURNING, near) or 0, amounts(game, "near")), (0, []))


def cratered(nodes):
    """A game with a Meteor crater burning ahead (cast from the test panel), a prey of one
    health at its middle and an enemy 0.7 blocks outside its flames; the prey dies in them."""
    game = play("focus", "meteor", nodes=nodes)
    game.cast("meteor", test=True)
    game.tick(count=90)
    crater = things(game, "weapons.thing")[0]
    reach = numbers("focus")["CRATER_REACH"]
    game.mob(0.5 - crater.pos[0], crater.pos[2] - 0.5, health=1.0, name="prey")
    game.mob(0.5 - crater.pos[0], crater.pos[2] + reach + 0.7 - 0.5, name="outer")
    game.tick(count=25)
    return game, crater


def fuel():
    b, a = PLAIN["focus"], numbers("focus")
    game, crater = cratered(["fuel"])
    check("fuel: an enemy died in the flames: the crater grew 1 block wider", game.score("weapons.a.fuel_wider", crater), 1)
    check("fuel: and it lasts 2 s longer", game.score("weapons.t.life", crater), a["CRATER_TICKS"] + N["FUEL_LONGER"])
    game.tick(count=25)
    burn = b * a["CRATER_FACTOR"] // 1000
    check("fuel: the wider flames now burn the enemy a step outside", burn in amounts(game, "outer"), True)

    game, crater = cratered([])
    game.tick(count=25)
    check("fuel: without the node the crater keeps its width and its life",
          (game.score("weapons.a.fuel_wider", crater) or 0, game.score("weapons.t.life", crater), amounts(game, "outer")),
          (0, a["CRATER_TICKS"], []))

    # the flames of a Flame Wall: an enemy that dies in them feeds the wall; an enemy a block
    # past its end is in the flames once it grew
    for nodes in (["fuel"], []):
        game = play("focus", "flame_wall", nodes=nodes)
        game.mob(0, 3.4, health=1.0, name="victim")
        edge = game.mob(a["WALL_HALF"] + 1, 3.4, name="edge")
        game.cast("flame_wall")
        game.tick(count=60)
        wall, flames = things(game, "weapons.flame_wall"), things(game, "weapons.wall_flame")
        left = [game.score("weapons.t.life", e) - game.score("weapons.t.age", e) for e in wall + flames]
        fed = bool(nodes)
        check(f"fuel: {'with' if fed else 'without'} the node, an enemy that died in a Flame Wall " + ("makes it a block wider at each end (a flame more there), sets on fire what stands there, and makes the wall and its flames last 2 s longer together" if fed else "changes nothing"),
              (game.score("weapons.a.fuel_wider", wall[0]) or 0, len(flames), (game.score(BURNING, edge) or 0) > 0, max(left) - min(left) <= 1,
               game.score("weapons.t.life", wall[0])),
              (int(fed), 2 * a["WALL_HALF"] + 1 + 2 * fed, fed, True, a["WALL_TICKS"] + N["FUEL_LONGER"] * fed))


def steamed(nodes):
    """A game with an enemy standing in a pool of water in the Fireball's path (projectiles
    fly through water: the ball must burst in it), and an enemy out of reach; the ball is
    cast and bursts on the enemy in the pool."""
    game = play("focus", "fireball", nodes=nodes)
    game.world.blocks[(0, 64, 8)] = "minecraft:water"
    game.world.blocks[(0, 65, 8)] = "minecraft:water"
    game.mob(0, 8.0, name="close")
    game.mob(3.5, 8.0, name="outside")
    game.cast("fireball")
    return game


def steam():
    b = PLAIN["focus"]
    game = steamed(["steam"])
    game.tick(count=30)
    check("steam: a fireball on water raises a cloud (a thing of the player)", len(things(game, "weapons.thing")), 1)
    game.tick(count=100)
    scald = b * N["STEAM_FACTOR"] // 1000
    scalds = [amount for amount in amounts(game, "close") if amount == scald]
    check("steam: the enemy in the cloud takes 60% each second for 5 s", len(scalds), 5)
    check("steam: an enemy outside the 4 blocks takes nothing", amounts(game, "outside"), [])

    game = steamed([])
    game.tick(count=130)
    check("steam: without the node the water only stops the ball", (len(things(game, "weapons.thing")), [amount for amount in amounts(game, "close") if amount == scald]), (0, []))


def backdrafted(nodes):
    """A game with Flame Wall: a victim of one health burns in the wall and dies of the burn;
    an enemy stands 1.8 blocks from it, out of the wall."""
    game = play("focus", "flame_wall", nodes=nodes)
    game.mob(0, 3.4, health=1.0, name="victim")
    game.mob(0, 5.2, name="near")
    game.cast("flame_wall")
    game.tick(count=60)
    return game


def backdraft():
    b = PLAIN["focus"]
    game = backdrafted(["backdraft"])
    check("backdraft: the enemy that died burning explodes: 100% within 3 blocks", b in amounts(game, "near"), True)

    game = backdrafted([])
    check("backdraft: without the node nothing explodes", amounts(game, "near"), [])


def pyre():
    b = PLAIN["focus"]
    # --- the weapon's damage is fire alone: with the keystone the whole bolt deals 30% more
    game = play("focus", "pyre")
    game.mob(0, 2.5, name="mob")
    swing(game)
    check("pyre: the fire of a hit deals 30% more", amounts(game, "mob")[:1], [b * (1000 + N["PYRE_MORE"]) // 1000])

    game = play("focus", "fireball")
    game.mob(0, 2.5, name="mob")
    swing(game)
    check("pyre: without the keystone the hit is the plain one", amounts(game, "mob")[:1], [b])

    # --- an enemy burning because of the player (the mark the Flame Wall leaves): 1% of the
    # max health each second it burns, nothing more once the fire is out
    def burning_game(nodes):
        game = play("focus", "flame_wall", nodes=nodes)
        game.tick()  # the player's number (weapons.pid) is given on the first tick
        enemy = game.mob(0, 4, name="enemy")
        game.world.set_score(enemy, BURNING, 60)
        game.world.set_score(enemy, f"{BURNING}.by", game.score("weapons.pid"))
        enemy.tags.add("weapons.marked")
        return game

    game = burning_game(["pyre"])
    full = game.score("weapons.hp")
    unit = game.score("weapons.max_hp") // 100
    game.tick(count=25)
    check("pyre: a second of burning costs 1% of the max health", game.score("weapons.hp"), full - unit)
    game.tick(count=20)
    check("pyre: another second, another 1%", game.score("weapons.hp"), full - 2 * unit)
    game.tick(count=45)  # the mark is long over
    rest = game.score("weapons.hp")
    game.tick(count=25)
    check("pyre: the loss stops when nothing burns any more", game.score("weapons.hp"), rest)

    game = burning_game([])
    full = game.score("weapons.hp")
    game.tick(count=60)
    check("pyre: without the keystone the fire costs nothing", game.score("weapons.hp"), full)


CASES = [wildfire, fuel, steam, backdraft, pyre]
