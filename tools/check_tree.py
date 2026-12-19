"""The skill trees on the model world (tools/game/world.py), without opening the game: buying
nodes with the clicks of the screen, and what the passives that are a plain bonus to a sub
effect give to a player holding a weapon of the tree (weapons:tree/<category>/bonuses).

    uv run --project <beet monorepo> --with jpype1 python tools/check_tree.py     (or check.bat)

Run it after a build. The screen itself is not drawn here (weapons:tree/<category>/open is
skipped): previews/tree_<category>.png shows it. What is expected comes from the texts and the
costs of the nodes in definitions/tree_<category>.bolt.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from game.player import Game, give  # noqa: E402
from game.report import check, run  # noqa: E402
from game.world import PACK  # noqa: E402

from landryl.abilities import SUPER_FULL, ability_cooldown, ability_mana, ability_number  # noqa: E402

CATEGORIES = ("acies", "gladius", "gravis", "hasta", "telum", "focus")
ELEMENTS = ("earth", "thunder", "water", "fire", "air", "light", "darkness")
NOT_YET = "Not in the game yet"


def tree_game(weapon, mastery=100):
    """A player holding the weapon, with that mastery level in every tree."""
    game = Game(weapon)
    for category in CATEGORIES:
        game.world.stubs[f"weapons:tree/{category}/open"] = None
        game.world.set_score(game.player, f"weapons.mastery.{category}", mastery)
    return game


def click(game, category, node):
    game.world.run(f"weapons:tree/{category}/node/{node}/click", game.context())


def level(game, category, node):
    return game.score(f"weapons.node.{category}.{node}") or 0


def bought(game, category, node, levels):
    """The node at that level, as after the clicks that buy it."""
    game.world.set_score(game.player, f"weapons.node.{category}.{node}", levels)
    game.recompute()


def points(game, category):
    game.world.run(f"weapons:tree/{category}/points", game.context())
    return game.world.score("#points", "weapons.calc")


def stat(game, key):
    return game.score(f"weapons.id.{key}") or 0


# =============================================================== the clicks
def buying():
    game = tree_game("test_acies", mastery=0)
    click(game, "acies", "death_sentence")
    check("no mastery level, no skill points: a click buys nothing", (level(game, "acies", "death_sentence"), points(game, "acies")), (0, 0))

    game = tree_game("test_acies")
    click(game, "acies", "keen_edge")
    check("a node stays locked until a node linked to it is unlocked", level(game, "acies", "keen_edge"), 0)
    for node in ("death_sentence", "puncture", "keen_edge", "keen_edge", "keen_edge", "keen_edge"):
        click(game, "acies", node)
    check("an ultimate (5), an ability (4), the three levels of a passive (1 each): 88 of 100 points left; a fourth click buys nothing",
          ([level(game, "acies", node) for node in ("death_sentence", "puncture", "keen_edge")], game.score("weapons.ultimate.acies"), points(game, "acies")), ([1, 1, 3], 1, 88))
    check("buying a passive asks for the player state again", game.score("weapons.held_uid"), -1)
    game.check()
    check("keen edge bought with clicks: +2% Critical Rate per level", stat(game, "criticalRate"), 6)
    slots = [f"weapons.slot.acies.{slot}" for slot in (1, 2, 3)]
    check("an ability bought goes into the first empty slot of the loadout", [game.score(slot) or 0 for slot in slots], [ability_number("acies", "puncture"), 0, 0])
    game.world.set_score(game.player, "weapons.super", SUPER_FULL)
    click(game, "acies", "killing_spree")
    check("another ultimate bought takes the place of the one in use: the super starts from empty",
          (game.score("weapons.ultimate.acies"), game.score("weapons.super")), (2, 0))
    game.world.set_score(game.player, "weapons.super", SUPER_FULL)
    click(game, "acies", "killing_spree")
    check("a click on the one in use changes nothing", (game.score("weapons.ultimate.acies"), game.score("weapons.super")), (2, SUPER_FULL))
    click(game, "acies", "blade_flurry")
    click(game, "acies", "puncture")
    check("the next ability bought into the next empty slot; one bought before stays where it is",
          [game.score(slot) or 0 for slot in slots], [ability_number("acies", "puncture"), ability_number("acies", "blade_flurry"), 0])

    game.world.run("weapons:tree/acies/reset", game.context())
    game.check()
    check("reset: every level and every point back, the bonus gone, the loadout empty",
          ([level(game, "acies", node) for node in ("death_sentence", "puncture", "keen_edge")], points(game, "acies"), stat(game, "criticalRate"), [game.score(slot) or 0 for slot in slots]),
          ([0, 0, 0], 100, 0, [0, 0, 0]))


# =============================================================== the passives that are plain bonuses
def bonuses():
    game = tree_game("test_gladius")
    game.recompute()
    health = game.score("weapons.max_hp")
    bought(game, "gladius", "iron_grip", 3)
    check("iron grip: +40 Health per level, in the max health", game.score("weapons.max_hp"), health + 120)
    bought(game, "gladius", "follow_through", 2)
    check("follow through: +8% Critical Damage Bonus per level", stat(game, "criticalDamageBonus"), 16)
    bought(game, "gladius", "faith", 3)
    check("faith: +5% Healing Efficiency per level", stat(game, "healingEfficiency"), 15)
    bought(game, "gladius", "second_wind", 2)
    bought(game, "gladius", "devotion", 2)
    check("a plain number names the sub effect counted over time, or the raw one (+12 Life Steal, +10 Health Regen per level)",
          [stat(game, "lifeSteal"), stat(game, "healthRegenRaw"), stat(game, "healthRegen")], [24, 20, 0])

    game = tree_game("test_gravis")
    bought(game, "gravis", "plating", 3)
    check("plating: +2% Defence against every element per level", [stat(game, f"{element}Defence") for element in ELEMENTS], [6] * len(ELEMENTS))

    plain = tree_game("test_gravis")
    plain.mob(0, 2)
    plain.tick(hold=True)
    plain.tick(count=10)
    game = tree_game("test_gravis")
    bought(game, "gravis", "stormcaller", 3)
    game.steady()
    game.mob(0, 2)
    game.tick(hold=True)
    game.tick(count=10)
    check("stormcaller: +4% Thunder Damage per level on the hits of a thunder weapon", [amount for _, _, amount in game.hits()], [amount * 112 // 100 for _, _, amount in plain.hits()])

    game = tree_game("test_acies")
    bought(game, "gladius", "weapon_master", 3)
    check("a passive of another tree gives nothing to the weapon held", stat(game, "criticalRate"), 0)
    give(game.player, "test_gladius", 2, slot="hotbar.1")
    game.player.selected = 1
    game.check()
    check("it counts as soon as a weapon of its tree is held", stat(game, "criticalRate"), 6)

    game = tree_game("test_acies")
    bought(game, "acies", "sleight_of_hand", 3)
    check("sleight of hand: -3% Spell Cooldown per level", stat(game, "spellCooldown"), -9)
    bought(game, "acies", "slip_away", 2)
    check("slip away: -5% Spell Cost per level (its style's abilities cost mana, not cooldowns)", stat(game, "spellCost"), -10)
    bought(game, "acies", "killer_instinct", 2)
    check("a passive that is not a plain bonus changes no sub effect", [stat(game, key) for key in ("criticalRate", "criticalDamageBonus", "airDamage")], [0, 0, 0])

    # the plain bonuses to the mana sub effects act now that mana reads them
    game = tree_game("test_acies")
    most = game.score("weapons.mana_max")
    bought(game, "acies", "dusk", 2)
    check("dusk: +8 Max Mana per level, in the most mana", (stat(game, "rawMaxMana"), game.score("weapons.mana_max")), (16, most + 16))
    game = tree_game("test_hasta")
    bought(game, "hasta", "flow", 2)
    check("flow (hasta): +4 Mana Regen per level", stat(game, "manaRegen"), 8)
    game = tree_game("false_orb_of_dominance")
    bought(game, "focus", "efficiency", 2)
    check("efficiency: -4% Spell Cost per level", stat(game, "spellCost"), -8)


# =============================================================== what the hover texts say
def hover_texts():
    shown = (PACK / "data/weapons/function/tree/acies/open.mcfunction").read_text(encoding="utf-8")

    def not_yet(text):
        end = shown.index(text) + len(text)
        return NOT_YET in shown[end:end + 80]

    # a passive that acts, a moveset change, an ability, an ultimate, a passive that is not a
    # plain bonus, sub effects and a keystone that are made, plain bonuses to sub effects the
    # abilities read (Spell Range, Spell Cooldown), and what acted only once mana did: a mana
    # bonus, Cold Blood, Sleight of Hand
    acting = ("+2% Critical Rate per level.", "Every third stab of your main attack strikes twice.", "A stab at a weak point: 180% damage, always a critical hit.",
              "the enemy takes at once 40% of the damage you dealt to it meanwhile.", "+6% damage per level to enemies below half health.",
              "bursts: enemies within 3 blocks take half of the killing blow.", "Your critical hits deal 30% more damage. Your other hits deal 20% less.",
              "stays for 4 s: enemies in it take 40% damage each second.", "+6% Spell Range per level.", "-5% Spell Cost per level.",
              "-3% Spell Cooldown per level.", "your next ability costs 15% less per level: its cooldown, or its mana.", "+8 Max Mana per level.")
    check("hover text: no node says it changes nothing any more", [not_yet(text) for text in acting], [False] * len(acting))
    for category in CATEGORIES:
        tree_shown = (PACK / f"data/weapons/function/tree/{category}/open.mcfunction").read_text(encoding="utf-8")
        check(f"hover text: every node of the {category} tree is in the game", NOT_YET in tree_shown, False)

    # an ability says what casting it costs: its mana, or its cooldown, never both
    def costs(text, window=140):
        end = shown.index(text) + len(text)
        return ("Mana:" in shown[end:end + window], "Cooldown:" in shown[end:end + window])

    check("hover text: an ability that costs mana says its mana, and no cooldown",
          costs("Appear behind an enemy within 10 blocks. Your next stab deals 150% damage."), (True, False))
    check("hover text: one that costs none says only its cooldown",
          costs("A stab at a weak point: 180% damage, always a critical hit."), (False, True))
    check("hover text: the numbers come from landryl/abilities.py",
          (f"Mana: {ability_mana('acies', 'shadowstep', 4)}" in shown, f"Cooldown: {ability_cooldown('acies', 'puncture', 4) / 20:g} s" in shown), (True, True))


# =============================================================== icons of the abilities and ultimates
def icons():
    """Each ability and ultimate tile carries its icon (font weapons:icons, landryl/icons.py), and
    the icon brings the pen back: the rows keep their width (the build's check_layout)."""
    from landryl.abilities import ABILITIES, ULTIMATES
    shown = (PACK / "data/weapons/function/tree/acies/open.mcfunction").read_text(encoding="utf-8")
    check("icons: one over each ability and ultimate of the tree", shown.count('font: "weapons:icons"') >= len(ABILITIES["acies"]) + len(ULTIMATES["acies"]), True)


run(buying, bonuses, hover_texts, icons)
