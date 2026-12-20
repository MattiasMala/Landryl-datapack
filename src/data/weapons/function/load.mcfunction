# After /reload: scoreboards, weapon models (weapons:db models.<id>), the shared tooltip
# components (enchantments, levels), the combat tables and a chat message.
from bolt import Runtime
from weapons:abilities import ability_objectives, make_abilities
from weapons:forge import MODELS, TABLES, VANILLA, load_weapons, player_objectives
from weapons:moves import check_nodes, make_images, make_trails
from weapons:impact import make_impact
from weapons:hud import HUD_OBJECTIVES, make_hud
from weapons:loadout import loadout_objectives, make_loadout
from weapons:tree import tree_objectives
from weapons:vfx import make_vfx
from landryl.abilities import ABILITIES, LOADOUT
from landryl.combat import ATTACKS, COMBAT_OBJECTIVES, HEALTH_OBJECTIVES, RIGHT_CLICK_ITEM, SPEED_TIERS, acting_flags, cooldown_ticks
from landryl.impact import IMPACT_OBJECTIVES
from landryl.moves import MOVE_OBJECTIVES
from landryl.tree import TRIGGER
from landryl.vfx import DISPLAY_LIMIT, DISPLAY_LIMIT_FIRST, DISPLAYS, OPTIONS, VFX_OBJECTIVES
append function_tag minecraft:load {"values": [__name__]}

# The skill tree says which moveset nodes act in game (landryl/moves.py IMPLEMENTED): each of them
# must be read by a move. The functions that read them are compiled first; they also say which
# kinds of shot there are, for the trails of the projectiles (weapons:combat/projectile/trail).
# The same for the abilities (landryl/abilities.py ABILITIES, weapons:ability/<category>), for
# the effects every one of these functions asks for (weapons:vfx) and for the blows (weapons:impact).
NODE_READERS = ["weapons:combat/attack", "weapons:combat/tick", "weapons:combat/hit"]
for category_name in ATTACKS:
    NODE_READERS.append(f"weapons:move/{category_name}/attack")
for category_name in ATTACKS:
    if ABILITIES[category_name]:
        NODE_READERS.append(f"weapons:ability/{category_name}")
for reader in NODE_READERS:
    ctx.inject(Runtime).import_module(reader)
check_nodes()
make_trails()
make_images()
make_abilities()
make_loadout()
make_hud()
make_vfx()
make_impact()

COUNT = len(load_weapons())
scoreboard objectives add weapons.calc dummy
scoreboard objectives add weapons.held_uid dummy
scoreboard players set #ten weapons.calc 10
scoreboard players set #twenty weapons.calc 20
scoreboard players set #hundred weapons.calc 100
scoreboard players set #thousand weapons.calc 1000
for objective in [*player_objectives(), *COMBAT_OBJECTIVES, *MOVE_OBJECTIVES, *HEALTH_OBJECTIVES, *tree_objectives(), *VFX_OBJECTIVES, *ability_objectives(), *HUD_OBJECTIVES, *loadout_objectives(), *IMPACT_OBJECTIVES]:
    scoreboard objectives add objective dummy
# the options of the pack (landryl/vfx.py): each keeps the value somebody gave it; the first time, the display entities are made
scoreboard objectives add OPTIONS dummy {text: "Landryl Weapons options"}
# an objective that is already there keeps the name it was made with, so the name is set again
scoreboard objectives modify OPTIONS displayname {text: "Landryl Weapons options"}
execute unless score DISPLAYS OPTIONS matches -2147483648.. run scoreboard players set DISPLAYS OPTIONS 1
execute unless score DISPLAY_LIMIT OPTIONS matches -2147483648.. run scoreboard players set DISPLAY_LIMIT OPTIONS DISPLAY_LIMIT_FIRST
# clicks in the skill tree dialogs (weapons:tree/trigger); the chat line of each click shows this name
scoreboard objectives add TRIGGER trigger {text: "Skill Tree"}
# clicks in the loadout dialogs (G, weapons:loadout/trigger)
scoreboard objectives add LOADOUT trigger {text: "Abilities"}
data remove storage weapons:db skill_bonus
data remove storage weapons:db effects
data remove storage weapons:db effect_levels
data remove storage weapons:db empty_slot
# right click with a Focus or Telum weapon (see weapons:combat/tick)
USE_CRITERION = f"minecraft.used:minecraft.{RIGHT_CLICK_ITEM}"
scoreboard objectives add weapons.use USE_CRITERION
# the weapon dropped with Q (weapons:ability/key)
DROP_CRITERION = f"minecraft.dropped:minecraft.{RIGHT_CLICK_ITEM}"
scoreboard objectives add weapons.dropped DROP_CRITERION
# vanilla damage blocked by Resistance V: the hits on the virtual health (weapons:health/hurt)
scoreboard objectives add weapons.hurt minecraft.custom:minecraft.damage_resisted
# the held weapon and the armour of every player are read again (new sub effects, damage, speed)
scoreboard players set @a weapons.held_uid -1
# the click boxes of the old left-click system
kill @e[type=interaction, tag=weapons.click]

# plain names for the admin panel (weapons:admin)
DISPLAY_NAMES = {"enchantments": {}}
for enchantment_id in VANILLA.enchantments:
    DISPLAY_NAMES["enchantments"][enchantment_id] = VANILLA.enchantment_name(enchantment_id)
data modify storage weapons:db names set value DISPLAY_NAMES

data remove storage weapons:db models
for weapon_id, weapon_model in MODELS.items():
    data modify storage weapons:db f"models.{weapon_id}" set value weapon_model

ENCHANTMENT_TABLE = TABLES.enchantments
EMPTY_ENCHANTMENT = TABLES.empty_enchantment
ENCHANT_LEVELS = TABLES.enchant_levels
data modify storage weapons:db enchantments set value ENCHANTMENT_TABLE
# what an enchantment slot of a weapon or of each armour piece can hold to do something
ACTING = acting_flags(VANILLA)
data modify storage weapons:db acting set value ACTING
data modify storage weapons:db empty_enchantment set value EMPTY_ENCHANTMENT
data modify storage weapons:db enchant_levels set value ENCHANT_LEVELS

# info lines (weapons:text/info) and attack speeds (weapons:speed/*)
SPEED_LINES = TABLES.speed_lines
DAMAGE_PARTS = TABLES.damage_parts
DAMAGE_GAP = TABLES.damage_gap
SPEED_TICKS = cooldown_ticks()
SPEED_NAMES = []
SPEED_INDEX = {}
for tier_index, tier_entry in enumerate(SPEED_TIERS):
    SPEED_NAMES.append(tier_entry[0])
    SPEED_INDEX[tier_entry[0]] = tier_index
data modify storage weapons:db speed_lines set value SPEED_LINES
data modify storage weapons:db speed_ticks set value SPEED_TICKS
data modify storage weapons:db speed_names set value SPEED_NAMES
data modify storage weapons:db speed_tiers set value SPEED_INDEX
data modify storage weapons:db damage_parts set value DAMAGE_PARTS
data modify storage weapons:db damage_gap set value DAMAGE_GAP
ELEMENT_PILLS = TABLES.element_pills
data modify storage weapons:db element_pills set value ELEMENT_PILLS

NOTICE = {"text": f"[Landryl Weapons] {COUNT} weapons ready: ", "color": "gold", "extra": [{"text": "/function weapons:list", "color": "yellow", "underlined": True, "click_event": {"action": "suggest_command", "command": "/function weapons:list"}}]}
tellraw @a NOTICE
