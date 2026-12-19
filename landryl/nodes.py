"""The sub effects, keystones and passives of the skill trees that are made (docs/spells,
"Sub effects, keystones and passives"): what the nodes that are neither abilities, ultimates,
moveset changes nor plain bonuses to a sub effect do in game.

A node listed here acts: a function reads it (`node()` of the module weapons:abilities, which
refuses a node that is not listed; the build refuses a listed node nothing reads), the skill
tree no longer says that buying it changes nothing (landryl/tree.py in_game), and its check is in
tools/nodes/<category>_<style>.py (tools/check_nodes.py). What each does is in
src/data/weapons/module/nodes/<category>_<style>.bolt.
"""
from pathlib import Path

__all__ = ["MADE", "MONSTERS", "made_nodes"]

# The monsters of the game (the entity types whose MobCategory is MONSTER): the enemies an
# allied wild animal of Wild Call hunts by itself, as the entity type tag weapons:monster
# (module weapons:nodes/telum_beastmaster). tools/build_monsters.py writes the list from the
# game's own registry; tools/check_load.py fails when it is no longer the game's.
MONSTERS = tuple((Path(__file__).parent / "monster_types.txt").read_text(encoding="utf-8").split())

# (category, style): the keys of its nodes that are made (the key of a node: its name in lower
# case with _ between the words, as in definitions/tree_<category>.bolt)
MADE: dict[tuple[str, str], tuple[str, ...]] = {
    ("acies", "Assassin"): (
        "pinned",
        "cold_blood",
        "death_from_above",
        "killer_instinct",
        "bloodburst",
        "lethal_echo",
        "perfect_crime",
    ),
    ("acies", "Outlaw"): (
        "scavenger",
        "return_to_sender",
        "footwork",
        "back_to_the_wall",
        "ricochet",
        "lucky_coin",
        "gambler_s_luck",
    ),
    ("acies", "Shadow"): (
        "lurker",
        "echo_of_night",
        "one_by_one",
        "dark_pool",
        "unseen",
    ),
    ("gladius", "Vanguard"): (
        "collision",
        "earthsplitter",
        "cut_the_line",
        "vortex",
        "unstoppable_force",
    ),
    ("gladius", "Crusader"): (
        "beacon",
        "daybreak",
        "hallowed_ground",
        "retribution",
        "selfless",
    ),
    ("gladius", "Bladedancer"): (
        "deflecting_wind",
        "wall_kick",
        "slipstream",
        "momentum",
        "cushion_of_air",
        "eye_of_the_storm",
    ),
    ("gravis", "Berserker"): (
        "tremor",
        "ragdoll",
        "bloodbath",
        "death_wish",
        "collateral",
    ),
    ("gravis", "Juggernaut"): (
        "battering_ram",
        "deflect",
        "choke_point",
        "living_fortress",
        "spiked_armour",
    ),
    ("gravis", "Earthshaker"): (
        "aftershock",
        "rubble",
        "totemic_link",
        "tectonic_shift",
        "conductive",
    ),
    ("hasta", "Lancer"): (
        "line_them_up",
        "vault",
        "reach_advantage",
        "far_shot",
        "tripwire",
    ),
    ("hasta", "Reaper"): (
        "blood_pact",
        "corpse_explosion",
        "soul_lantern",
        "unhallowed_ground",
        "night_harvest",
    ),
    ("hasta", "Tidecaller"): (
        "soaked",
        "undertow",
        "quench",
        "maelstrom",
        "rainmaker",
    ),
    ("telum", "Marksman"): (
        "high_ground",
        "long_shot",
        "one_shot",
        "clear_line",
        "pin",
    ),
    ("telum", "Beastmaster"): (
        "kinship",
        "tracker",
        "wild_call",
        "thick_fur",
        "pack_leader",
        "feeding_frenzy",
        "pounce",
    ),
    ("telum", "Saboteur"): (
        "scorched_earth",
        "blast_wave",
        "demolitionist",
        "chain_reaction",
        "salvage",
    ),
    ("focus", "Pyromancer"): (
        "wildfire",
        "fuel",
        "steam",
        "backdraft",
        "pyre",
    ),
    ("focus", "Arcanist"): (
        "leyline",
        "mind_over_matter",
        "displacement",
        "refraction",
        "spell_eater",
    ),
    ("focus", "Luminary"): (
        "consecrated_ground",
        "sunlit",
        "guiding_light",
        "lantern",
        "benediction",
    ),
}


def made_nodes(category: str) -> set[str]:
    """The keys of the nodes of a tree that are made."""
    return {key for (tree, _), keys in MADE.items() if tree == category for key in keys}
