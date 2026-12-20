"""The sub effects and the keystone of the Earthshaker style of the Gravis tree
(src/data/weapons/module/nodes/gravis_earthshaker.bolt), played on the model world
(tools/check_nodes.py). What is expected comes from the texts of the nodes
(definitions/tree_gravis.bolt); the numbers the texts do not give are read from the sources."""
import re
from pathlib import Path

from check_abilities import PACED, EVENTS, PLAIN, amounts, named, numbers, play, swing, things
from game.report import check, near

ROOT = Path(__file__).resolve().parents[2]
MODULE = (ROOT / "src/data/weapons/module/nodes/gravis_earthshaker.bolt").read_text(encoding="utf-8")
MINE = {name: float(value) if "." in value else int(value)
        for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", MODULE, re.M)}
B = PLAIN["gravis"]  # a swing of the weapon, and the shards a swing breaks out of a rock
A = PACED["gravis"]  # 100% of an ability: the slams, the rock a slam pushed an enemy against
N = numbers("gravis")


def aftershock():
    # "Where one of your slams lands, the ground shakes again a second later for 50% damage."
    # Fissure: its slam is told as a circle of 5 blocks around the middle of the line.
    game = play("gravis", "fissure", nodes=["aftershock"])
    game.mob(0, 2, name="front"), game.mob(2, 5, name="aside")
    game.cast("fissure")
    at = 1 + EVENTS["gravis_fissure"][0]
    game.tick(count=at + MINE["AFTERSHOCK_DELAY"] + 2)
    check("aftershock: the slam, then its whole area again a second later for 50%",
          sorted(named(game.hits())),
          sorted([(at, "front", A * N["FISSURE_FACTOR"] // 1000),
                  (at + MINE["AFTERSHOCK_DELAY"], "front", A * MINE["AFTERSHOCK_FACTOR"] // 1000),
                  (at + MINE["AFTERSHOCK_DELAY"], "aside", A * MINE["AFTERSHOCK_FACTOR"] // 1000)]))

    game = play("gravis", "fissure")
    game.mob(0, 2, name="front"), game.mob(2, 5, name="aside")
    game.cast("fissure")
    game.tick(count=at + MINE["AFTERSHOCK_DELAY"] + 2)
    check("aftershock: without the node, the slam alone",
          named(game.hits()), [(at, "front", A * N["FISSURE_FACTOR"] // 1000)])


def rubble():
    # "Your slams throw up rocks that stay for 6 s. Enemies pushed into them take 100%
    # damage, and your swings shatter them into shards that hit all around."
    game = play("gravis", "thunderclap", nodes=["rubble"])
    enemy = game.mob(0, 1.5, name="enemy")
    game.cast("thunderclap")
    at = 1 + EVENTS["gravis_clap"][0]
    game.tick(count=at + 1)
    rocks = things(game, "weapons.rubble_rock")
    check("rubble: the slam throws up a rock where it lands", len(rocks), 1)
    near("rubble: the rock stands at the slam", rocks[0].pos, (0.5, 64.0, 0.5))

    # pushed into the rock: a second clap that carries Knockback pushes the enemy, a rock
    # within reach of it (a clap is not a swing: nothing shatters)
    game.world.set_score(game.player, "weapons.enchantment.knockback", 1)
    game.cast("thunderclap")
    game.tick(count=at + 2)
    check("rubble: the enemy pushed against the rock takes the blow, then 100% more",
          amounts(game, "enemy"),
          [A * N["CLAP_FACTOR"] // 1000, A * N["CLAP_FACTOR"] // 1000, A * MINE["ROCK_FACTOR"] // 1000])

    # a swing shatters the rock into shards that hit all around it
    game = play("gravis", "thunderclap", nodes=["rubble"])
    game.mob(0, 1.5, name="enemy")
    game.cast("thunderclap")
    game.tick(count=at + 1)
    swing(game)
    check("rubble: a swing shatters the rock, its shards hit all around",
          (amounts(game, "enemy"), things(game, "weapons.rubble_rock")),
          ([A * N["CLAP_FACTOR"] // 1000, B, B * MINE["SHARD_FACTOR"] // 1000], []))

    game = play("gravis", "thunderclap", nodes=["rubble"])
    game.cast("thunderclap")
    game.tick(count=at + MINE["ROCK_LIFE"] + 2)
    check("rubble: a rock left alone is gone after 6 s", things(game, "weapons.rubble_rock"), [])

    game = play("gravis", "thunderclap")
    enemy = game.mob(0, 1.5, name="enemy")
    game.cast("thunderclap")
    game.tick(count=at + 1)
    game.world.set_score(game.player, "weapons.enchantment.knockback", 1)
    swing(game)
    check("rubble: without the node, no rock and no crash",
          (things(game, "weapons.rubble_rock"), amounts(game, "enemy")),
          ([], [A * N["CLAP_FACTOR"] // 1000, B]))


def totemic_link():
    # "Each of your slams also erupts around your totem."
    game = play("gravis", "ancestral_totem", nodes=["totemic_link", "thunderclap"])
    linked = game.mob(0, 6.5, name="linked")  # 4.5 from the totem: out of its slams, in the echo
    game.cast("ancestral_totem")
    planted = 1 + EVENTS["gravis_totem"][0]
    game.tick(count=planted + 1)
    game.player.pos = (0.5, 64.0, -9.5)  # far away: the clap itself cannot reach the enemy
    game.cast("thunderclap")
    at = game.world.tick + 1 + EVENTS["gravis_clap"][0]
    game.tick(count=1 + EVENTS["gravis_clap"][0] + 2)
    check("totemic link: the slam erupts around the totem too, with its own factor",
          named(game.hits(linked)), [(at, "linked", A * N["CLAP_FACTOR"] // 1000)])

    # the totem's own slams do not echo on themselves
    game = play("gravis", "ancestral_totem", nodes=["totemic_link"])
    game.mob(0, 3, name="near it")
    game.cast("ancestral_totem")
    game.tick(count=planted + N["TOTEM_EVERY"] + 2)
    check("totemic link: the totem's own slam lands once, not twice",
          amounts(game, "near it"), [A * N["TOTEM_FACTOR"] // 1000])

    game = play("gravis", "ancestral_totem", nodes=["thunderclap"])
    linked = game.mob(0, 6.5, name="linked")
    game.cast("ancestral_totem")
    game.tick(count=planted + 1)
    game.player.pos = (0.5, 64.0, -9.5)
    game.cast("thunderclap")
    game.tick(count=1 + EVENTS["gravis_clap"][0] + 2)
    check("totemic link: without the node, nothing erupts at the totem", game.hits(linked), [])


def tectonic_shift():
    # "Your slams hit an area 50% larger and land half a second late."
    game = play("gravis", "thunderclap", nodes=["tectonic_shift"])
    game.mob(0, 3, name="near"), game.mob(0, 8, name="wide")  # 8: outside the 6, inside 6 × 1.5
    game.cast("thunderclap")
    at = 1 + EVENTS["gravis_clap"][0]
    game.tick(count=at)
    check("tectonic shift: on the tick of the blow, nothing lands yet", game.hits(), [])
    game.tick(count=MINE["TECTONIC_DELAY"] + 1)
    check("tectonic shift: half a second late, the slam lands on an area half larger",
          sorted(named(game.hits())),
          sorted([(at + MINE["TECTONIC_DELAY"], "near", A * N["CLAP_FACTOR"] // 1000),
                  (at + MINE["TECTONIC_DELAY"], "wide", A * N["CLAP_FACTOR"] // 1000)]))

    game = play("gravis", "thunderclap")
    game.mob(0, 3, name="near"), game.mob(0, 8, name="wide")
    game.cast("thunderclap")
    game.tick(count=at + MINE["TECTONIC_DELAY"] + 2)
    check("tectonic shift: without the node, the slam lands at once, no wider",
          named(game.hits()), [(at, "near", A * N["CLAP_FACTOR"] // 1000)])


def conductive():
    # "Your lightning runs through water: it hits every enemy standing in the same water,
    # and in the rain it jumps twice."
    at = 1 + EVENTS["gravis_clap"][0]
    game = play("gravis", "thunderclap", nodes=["conductive"])
    game.mob(0, 3, name="bather"), game.mob(0, 10, name="far in water"), game.mob(2, 10, name="far and dry")
    game.world.blocks[(0, 64, 3)] = "minecraft:water"
    game.world.blocks[(0, 64, 10)] = "minecraft:water"
    game.cast("thunderclap")
    game.tick(count=at + 1)
    check("conductive: the lightning runs through the water to everyone standing in it",
          sorted(named(game.hits())),
          sorted([(at, "bather", A * N["CLAP_FACTOR"] // 1000),
                  (at, "far in water", A * N["CLAP_FACTOR"] // 1000)]))

    game = play("gravis", "thunderclap", nodes=["conductive"])
    game.mob(0, 3, name="a"), game.mob(0, 6.5, name="b"), game.mob(0, 10, name="c")
    game.world.raining = True
    game.cast("thunderclap")
    game.tick(count=at + 1)
    check("conductive: in the rain the lightning jumps twice",
          sorted(named(game.hits())),
          sorted([(at, name, A * N["CLAP_FACTOR"] // 1000) for name in ("a", "b", "c")]))

    game = play("gravis", "thunderclap", nodes=["conductive"])
    game.mob(0, 3, name="a"), game.mob(0, 6.5, name="b"), game.mob(0, 10, name="c")
    game.cast("thunderclap")
    game.tick(count=at + 1)
    check("conductive: in clear weather on dry ground, one jump only",
          sorted(name for _, name, _ in named(game.hits())), ["a", "b"])

    game = play("gravis", "thunderclap")
    game.mob(0, 3, name="bather"), game.mob(0, 10, name="far in water")
    game.world.blocks[(0, 64, 3)] = "minecraft:water"
    game.world.blocks[(0, 64, 10)] = "minecraft:water"
    game.world.raining = True
    game.cast("thunderclap")
    game.tick(count=at + 1)
    check("conductive: without the node, water and rain change nothing",
          sorted(name for _, name, _ in named(game.hits())), ["bather"])


CASES = [aftershock, rubble, totemic_link, tectonic_shift, conductive]
