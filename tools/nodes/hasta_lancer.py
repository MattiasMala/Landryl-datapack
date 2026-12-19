"""The sub effects and the keystone of the Lancer style of the Hasta tree
(src/data/weapons/module/nodes/hasta_lancer.bolt), played on the model world. What is
expected is worked out from the texts of definitions/tree_hasta.bolt; the numbers the texts
do not give are read from the module of the style (NODE) and from the ability file
(check_abilities.numbers)."""
import re
from pathlib import Path

from check_abilities import PLAIN, WEAPON, amounts, numbers, play, swing
from game.player import Game
from game.report import check, near
from game.world import Context
from landryl.abilities import PITCH_BANDS, impulse_number, pitch_band
from landryl.combat import HEALTH_SCALE

MODULE = Path(__file__).resolve().parents[2] / "src/data/weapons/module/nodes/hasta_lancer.bolt"
# the constants of the style's module (the numbers of the texts, and the choices to tune)
NODE = {name: float(value) if "." in value else int(value)
        for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", MODULE.read_text(encoding="utf-8"), re.M)}
B = PLAIN["hasta"]


def line_them_up():
    per = NODE["LINE_PER"]

    # three enemies on the thrust's line: the second and the third take 20% and 40% more
    game = Game(WEAPON["hasta"], nodes=["line_them_up"])
    game.mob(0, 1.5, name="first"), game.mob(0, 2.5, name="second"), game.mob(0, 3.5, name="third")
    swing(game)
    check("line them up: each enemy adds 20% for the next in the line",
          (amounts(game, "first"), amounts(game, "second"), amounts(game, "third")),
          ([B], [B * (1000 + per) // 1000], [B * (1000 + 2 * per) // 1000]))

    # a sweep is not a thrust: the low sweep hits them all plain
    game = Game(WEAPON["hasta"], nodes=["line_them_up", "low_sweep"])
    game.mob(0, 1.5, name="first"), game.mob(0, 2.5, name="second"), game.mob(0, 3.5, name="third")
    game.player.sneaking = True
    swing(game)
    check("line them up: a sweep is not a thrust, every hit is plain",
          (amounts(game, "first"), amounts(game, "second"), amounts(game, "third")), ([B], [B], [B]))

    # without the node every hit of the thrust is plain
    game = Game(WEAPON["hasta"])
    game.mob(0, 1.5, name="first"), game.mob(0, 2.5, name="second"), game.mob(0, 3.5, name="third")
    swing(game)
    check("line them up not bought: every hit is plain",
          (amounts(game, "first"), amounts(game, "second"), amounts(game, "third")), ([B], [B], [B]))


def vaulting_thrust(nodes, sprinting=True, pitch=60.0):
    """One thrust with the player sprinting (or not) and looking down at `pitch`; returns the
    game and the vault the launch asked for (0: none). The model has no physics: the player
    is taken off the ground so the landing does not come at once."""
    game = Game(WEAPON["hasta"], nodes=nodes)
    game.player.sprinting = sprinting
    game.player.rot = (0.0, pitch)
    game.tick(hold=True)
    game.player.on_ground = False
    asked = 0
    for _ in range(8):
        game.tick()
        asked = asked or (game.score("weapons.launch") or 0)
    return game, asked


def vault():
    factor = NODE["VAULT_FACTOR"]
    band = PITCH_BANDS[pitch_band(60.0)]
    leap = impulse_number(f"leap_5@{band}")

    # a thrust at the ground while sprinting asks the vault of 5 blocks, aimed for the pitch
    game, asked = vaulting_thrust(["vault"])
    check("vault: a thrust at the ground while sprinting vaults 5 blocks", asked, leap)
    check("vault: the landing is watched", (game.score("weapons.a.vaulting") or 0) > 0, True)

    # landing on an enemy deals 120% (the model flies nobody: the case lands the player)
    game.mob(0, 6, name="prey")
    game.tick(count=2)
    game.player.pos = (0.5, 64.0, 6.5)
    game.player.on_ground = True
    game.tick()
    check("vault: landing on an enemy deals 120%", amounts(game, "prey"), [B * factor // 1000])
    check("vault: the landing ends the vault", game.score("weapons.a.vaulting"), 0)

    # landing on nothing deals nothing
    game, _ = vaulting_thrust(["vault"])
    game.mob(0, 12, name="afar")
    game.tick(count=2)
    game.player.on_ground = True
    game.tick(count=2)
    check("vault: landing on nothing deals nothing", (game.hits(), game.score("weapons.a.vaulting")), ([], 0))

    # not sprinting, or not at the ground: no vault
    game, asked = vaulting_thrust(["vault"], sprinting=False)
    check("vault: no sprint, no vault", (asked, game.score("weapons.a.vaulting") or 0), (0, 0))
    game, asked = vaulting_thrust(["vault"], pitch=0.0)
    check("vault: a thrust ahead is no vault", (asked, game.score("weapons.a.vaulting") or 0), (0, 0))

    # without the node nothing happens
    game, asked = vaulting_thrust([])
    check("vault not bought: nothing happens", (asked, game.score("weapons.a.vaulting") or 0), (0, 0))


def harpooned(nodes, ahead):
    """A Harpoon into an enemy `ahead` blocks in front; returns the game and the enemy once
    the spear landed."""
    game = play("hasta", "harpoon", nodes=nodes)
    enemy = game.mob(0, ahead, name="hooked")
    game.cast("harpoon")
    game.tick(count=30)
    return game, enemy


def reach_advantage():
    speed, lift = NODE["PUSH_SPEED"], NODE["PUSH_LIFT"]

    # an enemy hit from 8 blocks is pushed straight back (the model has no physics: the push
    # is the Motion the node asks for)
    game, enemy = harpooned(["reach_advantage"], 8)
    check("reach advantage: the far hit lands", amounts(game, "hooked"), [B])
    near("reach advantage: hit from 8 blocks, pushed back (about 2 blocks)", Game.motion(enemy) or (0.0, 0.0, 0.0), (0.0, lift, speed), 0.01)
    check("reach advantage: the fall off a ledge is watched", (game.score("weapons.a.ledge", enemy) or 0) > 0, True)

    # pushed off a ledge, it takes the vanilla fall damage of the fall a second time
    enemy.on_ground = False
    game.tick()
    enemy.pos = (enemy.pos[0], 57.0, enemy.pos[2])
    enemy.on_ground = True
    game.tick()
    doubled = (64 - 57 - NODE["SAFE_FALL"]) * HEALTH_SCALE
    check("reach advantage: fallen 7 blocks, the fall damage is dealt again", amounts(game, "hooked"), [B, doubled])

    # a short drop is below the game's own fall damage: nothing more
    game, enemy = harpooned(["reach_advantage"], 8)
    enemy.on_ground = False
    game.tick()
    enemy.pos = (enemy.pos[0], 61.0, enemy.pos[2])
    enemy.on_ground = True
    game.tick(count=2)
    check("reach advantage: a drop of 3 blocks adds nothing", amounts(game, "hooked"), [B])

    # a hit from nearby pushes nothing
    game = Game(WEAPON["hasta"], nodes=["reach_advantage"])
    enemy = game.mob(0, 2, name="close")
    swing(game)
    check("reach advantage: a hit from 2 blocks pushes nothing", (amounts(game, "close"), Game.motion(enemy), game.score("weapons.a.ledge", enemy)), ([B], None, None))

    # without the node the far hit changes nothing
    game, enemy = harpooned([], 8)
    check("reach advantage not bought: no push, no watch", (amounts(game, "hooked"), Game.motion(enemy), game.score("weapons.a.ledge", enemy)), ([B], None, None))


def far_shot():
    less, per, start = NODE["FAR_LESS"], NODE["FAR_PER_BLOCK"], NODE["FAR_FROM"]
    cap = NODE["FAR_CAP"]

    # within 2 blocks a hit deals 15% less
    game = Game(WEAPON["hasta"], nodes=["far_shot"])
    game.mob(0, 1.5, name="close")
    swing(game)
    check("far shot: within 2 blocks, 15% less", amounts(game, "close"), [B * less // 1000])

    # a thrust from 3.5 blocks: one block beyond 2, one step more
    game = Game(WEAPON["hasta"], nodes=["far_shot"])
    game.mob(0, 3.5, name="mid")
    swing(game)
    check("far shot: 3.5 blocks out, one step of the bonus", amounts(game, "mid"), [B * (1000 + per) // 1000])

    # a Harpoon into an enemy 13 blocks out: the full 30%
    game, _ = harpooned(["far_shot"], 13)
    check("far shot: 13 blocks out, the full 30% more", amounts(game, "hooked"), [B * (1000 + cap) // 1000])

    # without the keystone every hit is plain
    game = Game(WEAPON["hasta"])
    game.mob(0, 1.5, name="close")
    swing(game)
    check("far shot not bought: the close hit is plain", amounts(game, "close"), [B])
    game, _ = harpooned([], 13)
    check("far shot not bought: the far hit is plain", amounts(game, "hooked"), [B])


def lay_trap(game, ahead):
    """A Wildfire Trap laid `ahead` blocks in front of the player, as the landed throw lays it."""
    game.world.run("weapons:ability/hasta/wildfire_trap/lay", Context(game.player, (0.5, 64.0, 0.5 + ahead), (0.0, 0.0)))


def tripwire():
    n = numbers("hasta")
    trap_hit = B * n["TRAP_FACTOR"] // 1000
    arm = int(n["TRAP_ARM"])

    # three traps 6 blocks apart: an enemy sets off the first, the chain reaches them all
    # (the third is 12 blocks from the first: it goes off through the second)
    game = Game(WEAPON["hasta"], nodes=["tripwire"])
    game.tick()  # the player gets their number (weapons.pid) on the first tick
    lay_trap(game, 4), lay_trap(game, 10), lay_trap(game, 16)
    game.tick(count=arm + 2)
    game.mob(0, 4, name="victim")        # on the first trap
    game.mob(0, 11.7, name="second_out")  # 1.7 from the second: in its blast, not on it
    game.mob(0, 17.7, name="third_out")   # 1.7 from the third, 7.7 from the second
    game.tick(count=2)
    check("tripwire: an enemy sets off a trap, the others go off in a chain",
          (amounts(game, "victim"), amounts(game, "second_out"), amounts(game, "third_out")),
          ([trap_hit], [trap_hit], [trap_hit]))

    # an enemy that walks into the spear tips sets off the trap near them too
    game = Game(WEAPON["hasta"], nodes=["tripwire"])
    game.tick()
    game.world.run("weapons:ability/hasta/spearfield/lay", Context(game.player, (0.5, 64.0, 3.5), (0.0, 0.0)))
    lay_trap(game, 8)
    game.tick(count=arm + 2)
    walker = game.mob(0, 3, name="walker")
    for _ in range(4):  # a block walked in the field (after the tick it enters): the spear tips hit
        walker.pos = (walker.pos[0], 64.0, walker.pos[2] + 0.5)
        game.tick()
    field_hit = B * n["FIELD_FACTOR"] // 1000
    check("tripwire: walking into the spear tips sets off the trap 4 blocks away",
          amounts(game, "walker"), [field_hit, trap_hit])

    # without the node only the trap the enemy is on goes off
    game = Game(WEAPON["hasta"])
    game.tick()
    lay_trap(game, 4), lay_trap(game, 10)
    game.tick(count=arm + 2)
    game.mob(0, 4, name="victim")
    game.mob(0, 11.7, name="second_out")
    game.tick(count=2)
    check("tripwire not bought: the other trap stays quiet",
          (amounts(game, "victim"), amounts(game, "second_out")), ([trap_hit], []))


CASES = [line_them_up, vault, reach_advantage, far_shot, tripwire]
