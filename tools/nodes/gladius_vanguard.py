"""The Vanguard nodes of the gladius tree (landryl/nodes.py MADE), played on the model world.
What is expected comes from the texts of definitions/tree_gladius.bolt; the numbers the
texts do not give are read from src/data/weapons/module/nodes/gladius_vanguard.bolt."""
import re
from pathlib import Path

from check_abilities import PACED, EVENTS, PLAIN, WEAPON, amounts, lay, named, numbers, play, raised, swing
from game.player import Game
from game.report import check, near
from game.world import Entity

from landryl.impact import VARIANTS, trench_columns

ROOT = Path(__file__).resolve().parents[2]
B = PLAIN["gladius"]
CRIT = 1500  # a critical hit with no Critical Damage Bonus, thousandths of the hit


def node_numbers():
    """The constants at the top of the style's module."""
    text = (ROOT / "src/data/weapons/module/nodes/gladius_vanguard.bolt").read_text(encoding="utf-8")
    return {name: float(value) if "." in value else int(value) for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", text, re.M)}


N = node_numbers()


def pushing_game(nodes=()):
    """A game whose sweeps push: Knockback 1 on the weapon."""
    game = Game(WEAPON["gladius"], nodes=nodes)
    game.world.set_score(game.player, "weapons.enchantment.knockback", 1)
    return game


def collision():
    bump = B * N["COLLISION_FACTOR"] // 1000

    # pushed into a wall: the 60% hit lands on the tick after the sweep
    game = pushing_game(["collision"])
    game.mob(0, 2, name="walled")
    game.world.solid.add((0, 64, 3))
    swing(game)
    check("collision: an enemy a sweep pushed into a wall takes 60% on top of the sweep", amounts(game, "walled"), [B, bump])

    # pushed into another enemy: both crash, each into the other (both are in the sweep)
    game = pushing_game(["collision"])
    game.mob(0, 2, name="first")
    game.mob(0, 2.9, name="second")
    swing(game)
    check("collision: two enemies pushed into each other each take the sweep and both crashes",
          (amounts(game, "first"), amounts(game, "second")), ([B, bump, bump], [B, bump, bump]))

    # a sweep that pushes nothing into anything: only the sweep
    game = pushing_game(["collision"])
    game.mob(0, 2, name="alone")
    swing(game)
    game.tick(count=N["COLLISION_TICKS"] + 2)
    check("collision: an enemy pushed into open ground takes only the sweep", amounts(game, "alone"), [B])

    # a sweep that does not push watches nobody
    game = Game(WEAPON["gladius"], nodes=["collision"])
    game.mob(0, 2, name="walled")
    game.world.solid.add((0, 64, 3))
    swing(game)
    check("collision: a sweep that does not push starts no collision", amounts(game, "walled"), [B])

    # without the node: nothing
    game = pushing_game()
    game.mob(0, 2, name="walled")
    game.world.solid.add((0, 64, 3))
    swing(game)
    check("without collision: only the sweep", amounts(game, "walled"), [B])


def earthsplitter():
    n = numbers("gladius")
    at = 1 + EVENTS["gladius_mortal"][0]

    game = play("gladius", "mortal_strike", ["earthsplitter"])
    lay(game, reach=8)
    game.mob(0, 2, name="near")
    game.mob(0, 5, name="far")
    game.cast("mortal_strike")
    game.tick(count=at)
    check("earthsplitter: the swept enemy takes 220% and 80%, the one 5 blocks out on the line takes 80%",
          sorted(named(game.hits())), sorted([(at, "near", PACED["gladius"] * 2200 // 1000), (at, "near", PACED["gladius"] * 800 // 1000), (at, "far", PACED["gladius"] * 800 // 1000)]))
    check("earthsplitter: the ground is thrown up along the 6 blocks of the line (one of the heaps of a trench)",
          sorted(raised(game)) in [sorted((c.x, 63, c.z) for c in trench_columns(6, heap)) for heap in range(VARIANTS)], True)

    game = play("gladius", "mortal_strike")
    lay(game, reach=8)
    game.mob(0, 5, name="far")
    game.cast("mortal_strike")
    game.tick(count=at)
    check("without earthsplitter: no line hit, no ground thrown up", (named(game.hits()), raised(game)), ([], {}))


def cut_the_line():
    def arrow(game, ahead, origin=None):
        shot = Entity("arrow", (0.5, 65.5, 0.5 + ahead))
        shot.origin = origin
        game.world.entities.append(shot)
        return shot

    game = Game(WEAPON["gladius"], nodes=["cut_the_line"])
    shooter = game.mob(4, 8, name="shooter")
    stray = arrow(game, 2.0)
    mob_shot = arrow(game, 1.2, origin=shooter)
    player_shot = arrow(game, 1.6, origin=game.ally(6, 6))
    behind = arrow(game, -2.5)
    swing(game)
    check("cut the line: a sweep cuts the projectiles in front that no player shot",
          (stray.removed, mob_shot.removed), (True, True))
    check("cut the line: a player's arrow, and one behind the player, fly on",
          (player_shot.removed, behind.removed), (False, False))

    game = Game(WEAPON["gladius"])
    stray = arrow(game, 2.0)
    swing(game)
    check("without cut the line: the projectile flies on", stray.removed, False)


def vortex():
    at = 1 + EVENTS["gladius_edge"][0]

    game = play("gladius", "sweeping_edge", ["vortex"])
    far = game.mob(0, 6, name="far")
    game.mob(0, 3, name="close")
    out = game.mob(0, 8, name="out")
    game.cast("sweeping_edge")
    game.tick()
    pulled = Game.motion(far)
    check("vortex: an enemy 6 blocks away is pulled when the cast begins", pulled is not None, True)
    near("vortex: thrown towards the player and up", pulled, (0.0, 0.42, -0.84))
    check("vortex: an enemy beyond 7 blocks is not pulled", Game.motion(out), None)
    game.tick(count=at - 1)
    check("vortex: the pull comes first, the hit lands on those within reach", named(game.hits()), [(at, "close", PACED["gladius"] * 1500 // 1000)])

    game = Game(WEAPON["gladius"], nodes=["vortex"])
    far = game.mob(0, 6, name="far")
    game.cast("bladestorm", test=True)
    game.tick()
    check("vortex: bladestorm pulls too, when it starts", Game.motion(far) is not None, True)

    game = play("gladius", "sweeping_edge")
    far = game.mob(0, 6, name="far")
    game.cast("sweeping_edge")
    game.tick(count=at)
    check("without vortex: nobody is pulled", Game.motion(far), None)


def unstoppable_force():
    stronger = B * N["FORCE_FACTOR"] // 1000

    # 20% more damage
    game = Game(WEAPON["gladius"], nodes=["unstoppable_force"])
    game.mob(0, 2, name="front")
    swing(game)
    check("unstoppable force: a hit deals 20% more", amounts(game, "front"), [stronger])

    # never critical: a weapon that always rolls critical hits deals the plain 120%
    game = Game(WEAPON["gladius"], nodes=["unstoppable_force"])
    game.world.set_score(game.player, "weapons.id.criticalRate", 100)
    game.mob(0, 2, name="front")
    swing(game)
    check("unstoppable force: a hit that rolled critical is not, and deals 120%", amounts(game, "front"), [stronger])
    game = Game(WEAPON["gladius"])
    game.world.set_score(game.player, "weapons.id.criticalRate", 100)
    game.mob(0, 2, name="front")
    swing(game)
    check("without the keystone: the same roll is a critical hit", amounts(game, "front"), [B * CRIT // 1000])

    # a critical hit a mark makes (Rising Cut's air juggle) is taken back too
    game = play("gladius", "rising_cut", ["unstoppable_force"])
    game.mob(0, 2, name="front")
    game.cast("rising_cut")
    game.tick(count=1 + EVENTS["gladius_rising"][0])
    swing(game)
    check("unstoppable force: a hit an ability would make critical stays plain (and 20% stronger)", amounts(game, "front")[-1], stronger)

    # push twice as far
    game = Game(WEAPON["gladius"], nodes=["unstoppable_force"])
    game.world.set_score(game.player, "weapons.enchantment.knockback", 1)
    front = game.mob(0, 2, name="front")
    swing(game)
    with_node = Game.motion(front)
    game = Game(WEAPON["gladius"])
    game.world.set_score(game.player, "weapons.enchantment.knockback", 1)
    front = game.mob(0, 2, name="front")
    swing(game)
    without = Game.motion(front)
    check("unstoppable force: the hit still pushes along the sweep", with_node is not None and without is not None, True)
    near("unstoppable force: the push goes twice as far", (with_node[0], with_node[2]), (2 * without[0], 2 * without[2]))


CASES = [collision, earthsplitter, cut_the_line, vortex, unstoppable_force]
