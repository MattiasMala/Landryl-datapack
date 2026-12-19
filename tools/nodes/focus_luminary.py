"""The sub effects and the keystone of the Luminary style of the Focus tree
(definitions/tree_focus.bolt), played on the model world: what each node's text says,
with its numbers, and that nothing changes without the node."""
import re

from check_abilities import PLAIN, ROOT, amounts, play, things
from game.report import check
from landryl.combat import LIGHT_HEAL

SMITE_FACTOR = 1600  # the text of Smite: 160% damage, and the ally nearest heals 5%
SMITE_HEAL = 5


def node_numbers():
    """The constants of the style's module (the numbers the texts do not give)."""
    text = (ROOT / "src/data/weapons/module/nodes/focus_luminary.bolt").read_text(encoding="utf-8")
    return {name: float(value) if "." in value else int(value) for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", text, re.M)}


def smite_at(game, ally=None):
    """Casts Smite at the enemy ahead and lets it land (its move hits on its second tick)."""
    game.cast("smite")
    game.tick(count=6)


def ally_heal(game, ally, boost=1000):
    """The heal Smite gives the nearest ally: 5% of their max health, times a boost."""
    base = SMITE_HEAL * 20 * game.score("weapons.max_hp", ally) // 2000
    return base * boost // 1000


def player_heal(game, percent):
    """What a heal of `percent` of the player's max health gives them, with their own
    Healing Efficiency and Light pieces (weapons:health/heal, health/mend)."""
    raw = percent * 20 * game.score("weapons.max_hp") // 2000
    grown = 1000 + (game.score("weapons.id.healingEfficiency") or 0) * 10 + LIGHT_HEAL * (game.score("weapons.pieces.light") or 0)
    return raw * grown // 1000


def consecrated_ground():
    nn = node_numbers()
    game = play("focus", "smite", nodes=["consecrated_ground"])
    game.world.set_score(game.player, "weapons.hp", 100)
    mob = game.mob(0, 1.5, name="mob")  # close: the player stands on the ground it leaves
    ally = game.ally(0.5, 2.0)
    smite_at(game)
    grounds = things(game, "weapons.lum.ground")
    check("consecrated ground: the spell hit leaves one glowing ground", len(grounds), 1)
    if grounds:
        check("consecrated ground: it glows where the enemy stood",
              tuple(round(c, 1) for c in grounds[0].pos), (0.5, 64.0, 2.0))
    hp_me, hp_ally = game.score("weapons.hp"), game.score("weapons.hp", ally)
    game.tick(count=40)  # two full seconds of the ground
    check("consecrated ground: on it the owner heals 2% of max health each second",
          game.score("weapons.hp") - hp_me, 2 * player_heal(game, nn["CONSECRATED_HEAL"]))
    check("consecrated ground: and so do the allies on it",
          game.score("weapons.hp", ally) - hp_ally, 2 * (nn["CONSECRATED_HEAL"] * 20 * 1000 // 2000))
    game.tick(count=70)  # past the 5 s of the text
    check("consecrated ground: the glow is gone after 5 s", things(game, "weapons.lum.ground"), [])

    game = play("focus", "smite", nodes=["consecrated_ground"])
    game.mob(0, 2, name="mob")
    game.tick(hold=True)
    game.tick(count=30)
    check("consecrated ground: a plain attack (a bolt) is no spell: it leaves nothing",
          things(game, "weapons.lum.ground"), [])

    game = play("focus", "smite")
    game.mob(0, 1.5, name="mob")
    smite_at(game)
    check("consecrated ground: without the node the spell leaves nothing", things(game, "weapons.lum.ground"), [])


def sunlit():
    for scene, boosted in (("by day under the sky", True), ("by night", False), ("under a roof", False), ("without the node", False)):
        game = play("focus", "smite", nodes=["sunlit"] if scene != "without the node" else [])
        if scene == "by night":
            game.world.daytime = 18000
        if scene == "under a roof":
            game.world.roofed = True
        game.mob(0, 5, name="mob")
        ally = game.ally(1.5, 5)
        hp0 = game.score("weapons.hp", ally)
        smite_at(game)
        wanted = ally_heal(game, ally, 1250 if boosted else 1000)
        check(f"sunlit: {scene} the heal given is {'25% stronger' if boosted else 'as written'}",
              game.score("weapons.hp", ally) - hp0, wanted)


def guiding_light():
    b = PLAIN["focus"]
    nn = node_numbers()
    game = play("focus", "smite", nodes=["guiding_light"])
    game.mob(0, 5, name="aimed", health=1000000.0)
    game.mob(2.0, 5, name="near the ally", health=1000000.0)  # off the view, nearest to the ally
    ally = game.ally(1.5, 5)
    hp0 = game.score("weapons.hp", ally)
    smite_at(game)
    check("guiding light: the healed ally sends a spark at the enemy nearest to them, for 60%",
          amounts(game, "near the ally"), [b * nn["GUIDE_FACTOR"] // 1000])
    check("guiding light: the smitten enemy takes only the smite", amounts(game, "aimed"), [b * SMITE_FACTOR // 1000])
    check("guiding light: the heal itself does not change", game.score("weapons.hp", ally) - hp0, ally_heal(game, ally))

    game = play("focus", "smite")
    game.mob(0, 5, name="aimed", health=1000000.0)
    game.mob(2.0, 5, name="near the ally", health=1000000.0)
    game.ally(1.5, 5)
    smite_at(game)
    check("guiding light: without the node no spark flies", amounts(game, "near the ally"), [])


def lantern():
    game = play("focus", "smite", nodes=["lantern"])
    game.mob(0, 5, name="mob")
    smite_at(game)
    spot = (0.5, 64.0, 5.5)  # where the pillar fell: the block at the enemy's feet
    check("lantern: the pillar leaves a light block of the game in the air", game.world.block(spot), "minecraft:light")
    check("lantern: one marker keeps it", len([e for e in game.markers() if "weapons.lum.lit" in e.tags]), 1)
    game.tick(count=300)
    check("lantern: the place is still lit after 15 s", game.world.block(spot), "minecraft:light")
    game.tick(count=320)  # past the 30 s of the text
    check("lantern: the light is taken away after 30 s", game.world.block(spot), "minecraft:air")
    check("lantern: its marker is gone with it", [e for e in game.markers() if "weapons.lum.lit" in e.tags], [])

    game = play("focus", "smite", nodes=["lantern"])
    game.mob(0, 5, name="mob")
    smite_at(game)
    check("lantern: lit again", game.world.block(spot), "minecraft:light")
    game.world.set_score(game.player, "weapons.attack", 0)  # the weapon is put away
    game.tick(count=2)
    check("lantern: the light goes out when its owner puts the weapon away", game.world.block(spot), "minecraft:air")

    game = play("focus", "smite")
    game.mob(0, 5, name="mob")
    smite_at(game)
    check("lantern: without the node no light is left", game.world.block(spot), "minecraft:air")


def benediction():
    b = PLAIN["focus"]
    nn = node_numbers()
    game = play("focus", "smite", nodes=["benediction"])
    game.mob(0, 5, name="mob", health=1000000.0)
    ally = game.ally(1.5, 5)
    hp0 = game.score("weapons.hp", ally)
    smite_at(game)
    check("benediction: the heal given is 40% stronger",
          game.score("weapons.hp", ally) - hp0, ally_heal(game, ally, 1000 + nn["BENEDICTION_HEAL"]))
    check("benediction: the spell deals 20% less",
          amounts(game, "mob"), [b * SMITE_FACTOR // 1000 * nn["BENEDICTION_SPELL"] // 1000])

    game = play("focus", "smite", nodes=["benediction"])
    game.mob(0, 2, name="mob", health=1000000.0)
    game.tick(hold=True)
    game.tick(count=30)
    check("benediction: the plain attack is no spell: its bolt deals its whole hit", amounts(game, "mob"), [b])

    game = play("focus", "smite")
    game.mob(0, 5, name="mob", health=1000000.0)
    ally = game.ally(1.5, 5)
    hp0 = game.score("weapons.hp", ally)
    smite_at(game)
    check("benediction: without the node the smite and its heal are as written",
          (amounts(game, "mob"), game.score("weapons.hp", ally) - hp0), ([b * SMITE_FACTOR // 1000], ally_heal(game, ally)))


CASES = [consecrated_ground, sunlit, guiding_light, lantern, benediction]
