"""The Bladedancer nodes of the gladius tree (landryl/nodes.py MADE), played on the model world.
What is expected comes from the texts of definitions/tree_gladius.bolt; the numbers the
texts do not give are read from src/data/weapons/module/nodes/gladius_bladedancer.bolt."""
import math
import re
from pathlib import Path

from check_abilities import EVENTS, LIFT_PUSH, PLAIN, WEAPON, amounts, launch_state, play, swing
from game.player import Game
from game.report import check, near
from game.world import Entity, snbt

from landryl.abilities import impulse_number

ROOT = Path(__file__).resolve().parents[2]
MODULE = (ROOT / "src/data/weapons/module/nodes/gladius_bladedancer.bolt").read_text(encoding="utf-8")
N = {name: float(value) if "." in value else int(value) for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", MODULE, re.M)}
B = PLAIN["gladius"]


def arrow(game, pos, origin=None):
    """A vanilla arrow in flight (Motion zero, so a push is seen in it)."""
    shot = Entity("arrow", pos)
    shot.origin = origin
    shot.nbt.put("Motion", snbt("[0.0d, 0.0d, 0.0d]"))
    game.world.entities.append(shot)
    return shot


def fall_to_floor(game, height):
    """The player in the air, fallen from `height` back to the floor (the model has no
    physics: the case moves them)."""
    game.tick(count=2)  # on the ground: the fall would start here
    game.player.on_ground = False
    game.player.pos = (0.5, float(height), 0.5)
    game.tick()  # the peak is remembered
    game.player.pos = (0.5, 64.0, 0.5)
    game.player.on_ground = True
    game.tick()  # the landing


def deflecting_wind():
    cut = 1 + EVENTS["gladius_wind"][0]

    # the blade flies down +Z at eye height: a stray arrow beside its path is pushed aside,
    # away from the blade, and a fire block on the path is blown out
    game = play("gladius", "wind_slash", ["deflecting_wind"])
    stray = arrow(game, (1.2, 65.0, 4.5))
    mine = arrow(game, (0.0, 65.0, 4.0), origin=game.ally(6, -3))
    game.world.blocks[(0, 65, 6)] = "minecraft:fire"
    game.cast("wind_slash")
    game.tick(count=cut + 8)
    pushed = Game.motion(stray)
    check("deflecting wind: a stray arrow beside the blade is pushed", pushed is not None and pushed != (0.0, 0.0, 0.0), True)
    near("deflecting wind: pushed aside at DEFLECT_SPEED, and a little up",
         (math.hypot(pushed[0], pushed[2]), pushed[1]), (N["DEFLECT_SPEED"], N["DEFLECT_LIFT"]), 0.05)
    check("deflecting wind: pushed away from the blade's line (to +X here)", pushed[0] > 0, True)
    check("deflecting wind: an arrow a player shot flies on", Game.motion(mine), (0.0, 0.0, 0.0))
    check("deflecting wind: the fire on the path is blown out", game.world.blocks.get((0, 65, 6)), "minecraft:air")

    # without the node the blade carries no wind
    game = play("gladius", "wind_slash")
    stray = arrow(game, (1.2, 65.0, 4.5))
    game.world.blocks[(0, 65, 6)] = "minecraft:fire"
    game.cast("wind_slash")
    game.tick(count=cut + 8)
    check("without deflecting wind: the arrow and the fire stay",
          (Game.motion(stray), game.world.blocks.get((0, 65, 6))), ((0.0, 0.0, 0.0), "minecraft:fire"))


def walled_jump(nodes):
    """A player with a wall right ahead, put in the air and rising (the model has no physics)."""
    game = Game(WEAPON["gladius"], nodes=nodes)
    game.world.solid.add((0, 64, 1))
    game.world.solid.add((0, 65, 1))
    game.tick(count=2)  # on the ground: the heights are remembered
    game.player.on_ground = False
    game.player.pos = (0.5, 64.4, 0.5)
    game.tick()  # rising against the wall
    return game


def wall_kick():
    kick = impulse_number("kick_3@0")  # the player looks level: the variant of pitch 0

    # rising against the wall: the kick is asked for, once per flight
    game = walled_jump(["wall_kick"])
    check("wall kick: the kick: the lift on its tick, its push asked for the next", launch_state(game), (LIFT_PUSH, kick))
    check("wall kick: the stronger attack is promised", (game.score("weapons.a.wall_kick_sweep") or 0) > 0, True)
    game.player.pos = (0.5, 64.8, 0.5)
    game.tick(count=2)
    check("wall kick: still rising on the wall, no second kick in the same flight", game.score("weapons.launch"), 0)

    # the next attack within 2 s deals 60% more, once
    game.player.pos = (0.5, 64.0, 0.5)
    game.player.on_ground = True
    game.mob(0, 2, name="foe")
    swing(game)
    swing(game)
    check("wall kick: the next attack deals 60% more, the one after is plain", amounts(game, "foe"), [B * N["KICK_FACTOR"] // 1000, B])

    # after 2 s the promise is gone
    game = walled_jump(["wall_kick"])
    game.player.pos = (0.5, 64.0, 0.5)
    game.player.on_ground = True
    game.tick(count=N["KICK_SWEEP_TICKS"] + 2)
    game.mob(0, 2, name="late")
    swing(game)
    check("wall kick: after 2 s the attack is plain again", amounts(game, "late"), [B])

    # on the ground the wall kicks nobody
    game = Game(WEAPON["gladius"], nodes=["wall_kick"])
    game.world.solid.add((0, 65, 1))
    game.tick(count=3)
    check("wall kick: standing against the wall is no jump", launch_state(game), (0, 0))

    # without the node the jump changes nothing
    game = walled_jump([])
    game.player.on_ground = True
    game.player.pos = (0.5, 64.0, 0.5)
    game.mob(0, 2, name="foe")
    swing(game)
    check("without wall kick: no kick, a plain attack", (launch_state(game), amounts(game, "foe")), ((0, 0), [B]))


def slipstream():
    at = 1 + EVENTS["gladius_dash"][0]

    game = play("gladius", "dash_strike", ["slipstream"])
    close = game.mob(0, 3, name="close")
    beyond = game.mob(0, 10, name="beyond")
    side = game.mob(3, 3, name="side")
    game.cast("dash_strike")
    game.tick(count=at)
    near("slipstream: an enemy on the dash line is dragged in the player's direction",
         Game.motion(close), (0.0, N["SLIP_LIFT"], N["SLIP_SPEED"]), 0.05)
    check("slipstream: enemies beyond the dash or beside it are not dragged",
          (Game.motion(beyond), Game.motion(side)), (None, None))

    game = play("gladius", "dash_strike")
    close = game.mob(0, 3, name="close")
    game.cast("dash_strike")
    game.tick(count=at)
    check("without slipstream: nobody is dragged", Game.motion(close), None)


def momentum():
    after = 2 + EVENTS["gladius_dash"][1]  # past the dash's own sweep

    for level in (1, 2):
        game = play("gladius", "dash_strike", ["momentum"])
        game.world.set_score(game.player, "weapons.node.gladius.momentum", level)
        game.cast("dash_strike")
        game.tick(count=after)
        game.mob(0, 2, name="foe")
        swing(game)
        check(f"momentum: level {level}, {6 * level}% more damage soon after the dash",
              amounts(game, "foe"), [B * (1000 + level * N["MOMENTUM_PER_LEVEL"]) // 1000])

    # after 3 s the momentum is gone
    game = play("gladius", "dash_strike", ["momentum"])
    game.cast("dash_strike")
    game.tick(count=N["MOMENTUM_TICKS"] + 3)
    game.mob(0, 2, name="late")
    swing(game)
    check("momentum: after 3 s the hit is plain again", amounts(game, "late"), [B])

    # without the node the dash changes nothing
    game = play("gladius", "dash_strike")
    game.cast("dash_strike")
    game.tick(count=after)
    game.mob(0, 2, name="foe")
    swing(game)
    check("without momentum: a plain hit after the dash", amounts(game, "foe"), [B])


def cushion_of_air():
    # a landing from 5 blocks: the gust shoves the enemies near away from the player
    game = Game(WEAPON["gladius"], nodes=["cushion_of_air"])
    game.world.set_score(game.player, "weapons.hp", game.score("weapons.max_hp"))
    close = game.mob(0, 2, name="close")
    out = game.mob(0, 7, name="out")
    fall_to_floor(game, 69)
    near("cushion of air: a landing from 5 blocks shoves the enemy near away",
         Game.motion(close), (0.0, N["GUST_LIFT"], N["GUST_SPEED"]), 0.05)
    check("cushion of air: an enemy beyond the gust stays", Game.motion(out), None)

    # every fall deals nothing (not just one)
    foe = game.mob(2, 0, name="foe")
    check("cushion of air: a hit that is not a fall still hurts", game.hurt(foe, 40) > 0, True)
    game.world.set_score(game.player, "weapons.hit.fall", 1)
    check("cushion of air: a fall deals nothing", game.hurt(foe, 40), 0)
    game.world.set_score(game.player, "weapons.hit.fall", 1)
    check("cushion of air: the next fall deals nothing too", game.hurt(foe, 40), 0)

    # a landing from less than 5 blocks sends no gust
    game = Game(WEAPON["gladius"], nodes=["cushion_of_air"])
    close = game.mob(0, 2, name="close")
    fall_to_floor(game, 68)
    check("cushion of air: a landing from 4 blocks sends no gust", Game.motion(close), None)

    # without the node the fall hurts and the landing is quiet
    game = Game(WEAPON["gladius"])
    game.world.set_score(game.player, "weapons.hp", game.score("weapons.max_hp"))
    close = game.mob(0, 2, name="close")
    fall_to_floor(game, 69)
    game.world.set_score(game.player, "weapons.hit.fall", 1)
    foe = game.mob(2, 0, name="foe")
    check("without cushion of air: no gust, and the fall hurts", (Game.motion(close), game.hurt(foe, 40) > 0), (None, True))


def eye_of_the_storm():
    game = Game(WEAPON["gladius"], nodes=["eye_of_the_storm"])
    game.mob(0, 2, name="foe")
    swing(game)
    game.player.on_ground = False
    swing(game)
    check("eye of the storm: 10% less on the ground, 30% more in the air",
          amounts(game, "foe"), [B * N["EYE_GROUND"] // 1000, B * N["EYE_AIR"] // 1000])

    game = Game(WEAPON["gladius"])
    game.mob(0, 2, name="foe")
    swing(game)
    game.player.on_ground = False
    swing(game)
    check("without eye of the storm: plain hits on the ground and in the air", amounts(game, "foe"), [B, B])


CASES = [deflecting_wind, wall_kick, slipstream, momentum, cushion_of_air, eye_of_the_storm]
