"""The sub effects, the keystone and the passives of the Assassin style of the Acies tree
(src/data/weapons/module/nodes/acies_assassin.bolt), played on the model world. What is
expected comes from the texts of definitions/tree_acies.bolt; the numbers the texts do not
give are read from the constants of the module."""
import re
from pathlib import Path

from check_abilities import PACED, CRIT, PLAIN, WEAPON, amounts, game_node_name, node_cost, numbers, swing
from game.player import Game
from game.report import check

from landryl.abilities import MANA_REGEN, MANA_UNIT, ability_cooldown, ability_mana

ROOT = Path(__file__).resolve().parents[2]
MODULE = (ROOT / "src/data/weapons/module/nodes/acies_assassin.bolt").read_text(encoding="utf-8")
N = {name: int(value) for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+)\s*(?:#.*)?$", MODULE, re.M)}
BASE = PLAIN["acies"]
# a Puncture from the test panel: always a critical hit, as the scoreboards compute it
PUNCTURE = PACED["acies"] * CRIT // 1000 * numbers("acies")["PUNCTURE_FACTOR"] // 1000


def walled_game(nodes):
    """An enemy two blocks ahead with a wall right behind it (one block further)."""
    game = Game(WEAPON["acies"], nodes=nodes)
    enemy = game.mob(0, 2, name="walled")
    game.world.solid.add((0, 64, 3))
    game.world.solid.add((0, 65, 3))
    return game, enemy


def cold_blood():
    # a kill by a hit of the player arms it; the next ability that starts a cooldown is 15%
    # shorter per level, and uses the kill up
    full = ability_cooldown("acies", "puncture", node_cost("acies", game_node_name("acies", "puncture")))
    for level in (1, 2):
        game = Game(WEAPON["acies"], nodes=["puncture"])
        game.world.set_score(game.player, "weapons.node.acies.cold_blood", level)
        game.mob(0, 2, name="prey", health=1.0)
        swing(game)
        check(f"cold blood {level}: a kill by a hit of the player arms it", game.score("weapons.a.cold_blood_armed"), 1)
        game.mob(0, 2, name="next")
        game.cast("puncture")
        game.tick()
        shorter = full * (1000 - level * 150) // 1000
        check(f"cold blood {level}: the next cooldown is {level * 15}% shorter, and the kill is used up",
              (game.score("weapons.cd.acies.puncture"), game.score("weapons.a.cold_blood_armed")), (shorter - 1, 0))
        game.tick(count=30)
        game.cast("puncture")
        game.tick()
        check(f"cold blood {level}: only the next one: the ability after starts its whole cooldown",
              game.score("weapons.cd.acies.puncture"), full - 1)

    # the next ability can be of either kind: armed, one that costs mana is cheaper instead
    mana_cost = ability_mana("acies", "shadowstep", node_cost("acies", game_node_name("acies", "shadowstep")))
    for level in (1, 2):
        game = Game(WEAPON["acies"], nodes=["shadowstep"])
        game.world.set_score(game.player, "weapons.node.acies.cold_blood", level)
        game.world.set_score(game.player, "weapons.id.manaRegen", -MANA_REGEN)  # the pool stands still
        game.mob(0, 2, name="prey", health=1.0)
        swing(game)  # the kill arms it
        full_pool = game.score("weapons.mana_max") * MANA_UNIT
        game.mob(0, 3, name="next")
        game.cast("shadowstep")
        game.tick(count=3)
        cheaper = mana_cost * (1000 - level * N["COLD_BLOOD_PER_LEVEL"]) // 1000
        check(f"cold blood {level}: the next spell costs {level * 15}% less mana, and the kill is used up",
              (full_pool - game.score("weapons.mana"), game.score("weapons.a.cold_blood_armed")), (cheaper * MANA_UNIT, 0))

    # without the node a kill shortens nothing
    game = Game(WEAPON["acies"], nodes=["puncture"])
    game.mob(0, 2, name="prey", health=1.0)
    swing(game)
    game.mob(0, 2, name="next")
    game.cast("puncture")
    game.tick()
    check("cold blood: without the node a kill shortens nothing",
          (game.score("weapons.a.cold_blood_armed"), game.score("weapons.cd.acies.puncture")), (None, full - 1))


def pinned():
    game, enemy = walled_game(["pinned"])
    swing(game)
    check("pinned: the first hit lands plain", amounts(game, "walled"), [BASE])
    game.tick(count=2)
    check("pinned: the enemy pushed on the wall is held there", (game.score("weapons.a.pinned_hold", enemy) or 0) > 0, True)
    check("pinned: held in place (its motion is zeroed every tick)", Game.motion(enemy), (0.0, 0.0, 0.0))
    # the wall gone, the next hit is the promised critical hit and promises no new one
    game.world.solid.clear()
    swing(game)
    swing(game)
    check("pinned: the next hit is a critical hit, the one after is not", amounts(game, "walled"), [BASE, BASE * CRIT // 1000, BASE])

    # no wall behind: nothing is promised
    game = Game(WEAPON["acies"], nodes=["pinned"])
    game.mob(0, 2, name="open")
    swing(game)
    swing(game)
    check("pinned: no wall, no critical hit", amounts(game, "open"), [BASE, BASE])

    # without the node the wall changes nothing
    game, enemy = walled_game([])
    swing(game)
    game.tick(count=2)
    swing(game)
    check("pinned: without the node nothing happens", (amounts(game, "walled"), game.score("weapons.a.pinned_hold", enemy)), ([BASE, BASE], None))


def fall_from(game, height):
    """The player in the air, fallen from `height` to the floor level."""
    game.tick(count=2)  # on the ground: the fall would start here
    game.player.on_ground = False
    game.player.pos = (0.5, float(height), 0.5)
    game.tick()  # the peak is remembered
    game.player.pos = (0.5, 64.0, 0.5)


def death_from_above():
    per_block, cap = N["DFA_PER_BLOCK"], N["DFA_CAP"]
    game = Game(WEAPON["acies"], nodes=["death_from_above"])
    game.world.set_score(game.player, "weapons.hp", game.score("weapons.max_hp"))
    game.mob(0, 2, name="under")
    fall_from(game, 68)
    swing(game)
    check("death from above: 4 blocks fallen, 15% more each", amounts(game, "under"), [BASE * (1000 + 4 * per_block) // 1000])

    # the landing that follows deals nothing, once; a hit that is not a fall passes
    foe = game.mob(2, 0, name="foe")
    check("death from above: a hit that is not a fall still hurts", game.hurt(foe, 40) > 0, True)
    game.world.set_score(game.player, "weapons.hit.fall", 1)
    check("death from above: the landing deals nothing", game.hurt(foe, 40), 0)
    game.world.set_score(game.player, "weapons.hit.fall", 1)
    check("death from above: only that landing", game.hurt(foe, 40) > 0, True)

    # a long fall: the bonus stops at 150%
    game = Game(WEAPON["acies"], nodes=["death_from_above"])
    game.mob(0, 2, name="under")
    fall_from(game, 90)
    swing(game)
    check("death from above: 26 blocks fallen, the bonus is capped", amounts(game, "under"), [BASE * (1000 + cap) // 1000])

    # on the ground the hit is plain; without the node the fall changes nothing
    game = Game(WEAPON["acies"], nodes=["death_from_above"])
    game.mob(0, 2, name="under")
    swing(game)
    check("death from above: on the ground the hit is plain", amounts(game, "under"), [BASE])
    game = Game(WEAPON["acies"])
    game.world.set_score(game.player, "weapons.hp", game.score("weapons.max_hp"))
    game.mob(0, 2, name="under")
    fall_from(game, 90)
    swing(game)
    game.world.set_score(game.player, "weapons.hit.fall", 1)
    foe = game.mob(2, 0, name="foe")
    check("death from above: without the node the fall changes nothing", (amounts(game, "under"), game.hurt(foe, 40) > 0), ([BASE], True))


def killer_instinct():
    per_level = N["KI_PER_LEVEL"]
    for level in (1, 2):
        game = Game(WEAPON["acies"], nodes=["killer_instinct"])
        game.world.set_score(game.player, "weapons.node.acies.killer_instinct", level)
        weak = game.mob(0, 2, name="weak")
        weak.health = weak.max_health * 0.4
        swing(game)
        check(f"killer instinct: level {level}, {6 * level}% more below half health", amounts(game, "weak"), [BASE * (1000 + level * per_level) // 1000])

    game = Game(WEAPON["acies"], nodes=["killer_instinct"])
    game.mob(0, 2, name="whole")
    half = game.mob(0, 5, name="half")
    half.health = half.max_health * 0.5
    swing(game)
    check("killer instinct: a whole enemy takes the plain hit", amounts(game, "whole"), [BASE])
    game = Game(WEAPON["acies"])
    weak = game.mob(0, 2, name="weak")
    weak.health = weak.max_health * 0.4
    swing(game)
    check("killer instinct: without the node the plain hit", amounts(game, "weak"), [BASE])


def bloodburst():
    game = Game(WEAPON["acies"], nodes=["bloodburst"])
    game.mob(0, 2, name="victim", health=1.0)
    game.mob(2, 2, name="near")
    game.mob(0, 7, name="far")
    game.cast("puncture", test=True)
    game.tick(count=12)
    check("bloodburst: the critical kill bursts on the enemies within 3 blocks, half the blow",
          (amounts(game, "victim"), amounts(game, "near"), amounts(game, "far")), ([PUNCTURE], [PUNCTURE // 2], []))

    # a plain killing blow does not burst
    game = Game(WEAPON["acies"], nodes=["bloodburst"])
    game.mob(0, 2, name="victim", health=1.0)
    game.mob(2, 2, name="near")
    swing(game)
    check("bloodburst: a kill that is not a critical hit does not burst", amounts(game, "near"), [])

    # without the node the critical kill does not burst
    game = Game(WEAPON["acies"])
    game.mob(0, 2, name="victim", health=1.0)
    game.mob(2, 2, name="near")
    game.cast("puncture", test=True)
    game.tick(count=12)
    check("bloodburst: without the node no burst", amounts(game, "near"), [])


def lethal_echo():
    game = Game(WEAPON["acies"], nodes=["lethal_echo"])
    game.mob(0, 2, name="victim", health=1.0)
    game.mob(1, 2, name="nearer")
    game.mob(3, 2, name="farther")
    swing(game)
    check("lethal echo: the killing blow lands again on the nearest enemy within 4 blocks, at half damage",
          (amounts(game, "victim"), amounts(game, "nearer"), amounts(game, "farther")), ([BASE], [BASE // 2], []))

    # nobody within 4 blocks: no echo
    game = Game(WEAPON["acies"], nodes=["lethal_echo"])
    game.mob(0, 2, name="victim", health=1.0)
    game.mob(0, 7, name="far")
    swing(game)
    check("lethal echo: nobody within 4 blocks, no echo", amounts(game, "far"), [])

    # a blow that does not kill does not echo; without the node nothing echoes
    game = Game(WEAPON["acies"], nodes=["lethal_echo"])
    game.mob(0, 2, name="sturdy")
    game.mob(1, 2, name="beside")
    swing(game)
    check("lethal echo: a blow that does not kill does not echo", amounts(game, "beside"), [])
    game = Game(WEAPON["acies"])
    game.mob(0, 2, name="victim", health=1.0)
    game.mob(1, 2, name="nearer")
    swing(game)
    check("lethal echo: without the node no echo", amounts(game, "nearer"), [])


def perfect_crime():
    crit, plain = N["CRIME_CRIT"], N["CRIME_PLAIN"]
    game = Game(WEAPON["acies"], nodes=["perfect_crime"])
    game.mob(0, 2, name="target")
    swing(game)
    check("perfect crime: a hit that is no critical hit deals 20% less", amounts(game, "target"), [BASE * plain // 1000])
    game.cast("puncture", test=True)
    game.tick(count=12)
    check("perfect crime: a critical hit deals 30% more", amounts(game, "target"), [BASE * plain // 1000, PUNCTURE * crit // 1000])

    game = Game(WEAPON["acies"])
    game.mob(0, 2, name="target")
    swing(game)
    check("perfect crime: without the keystone the plain hit", amounts(game, "target"), [BASE])


CASES = [cold_blood, pinned, death_from_above, killer_instinct, bloodburst, lethal_echo, perfect_crime]
