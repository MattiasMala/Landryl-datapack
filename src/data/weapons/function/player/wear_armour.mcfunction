# A worn armour piece (weapons:tmp instance, from the equipment slot): substats,
# Health, skill points, protection enchantment levels, and its element as one piece.
from landryl.combat import PROTECTIONS
from landryl.identifications import SKILLS

function weapons:instance/load_model with storage weapons:tmp instance
execute unless data storage weapons:tmp model{kind: "armour"} run return 0
execute unless function weapons:player/apex run return 0
function weapons:instance/compute with storage weapons:tmp instance
function weapons:instance/identifications with storage weapons:tmp instance

execute store result score #value weapons.calc run data get storage weapons:tmp model.health
scoreboard players operation @s weapons.armour_health += #value weapons.calc

# skill points: Apex fixed; otherwise primary (archetype), secondary (chosen), tertiary (rolled)
execute if data storage weapons:tmp model{fixed: 1b}:
    for skill_name in SKILLS:
        execute store result score #value weapons.calc run data get storage weapons:tmp f"model.skills.fixed.{skill_name}"
        scoreboard players operation @s f"weapons.skill.{skill_name}" += #value weapons.calc
execute if data storage weapons:tmp model{fixed: 0b}:
    for skill_name in SKILLS:
        PRIMARY_FILTER = f'model.skills{{primary:"{skill_name}"}}'
        SECONDARY_FILTER = f'instance.skills{{secondary:"{skill_name}"}}'
        TERTIARY_FILTER = f'instance.skills{{tertiary:"{skill_name}"}}'
        execute if data storage weapons:tmp PRIMARY_FILTER store result score #value weapons.calc run data get storage weapons:tmp model.skills.primary_points
        execute if data storage weapons:tmp PRIMARY_FILTER run scoreboard players operation @s f"weapons.skill.{skill_name}" += #value weapons.calc
        execute if data storage weapons:tmp SECONDARY_FILTER store result score #value weapons.calc run data get storage weapons:tmp model.skills.secondary_points
        execute if data storage weapons:tmp SECONDARY_FILTER run scoreboard players operation @s f"weapons.skill.{skill_name}" += #value weapons.calc
        execute if data storage weapons:tmp TERTIARY_FILTER store result score #value weapons.calc run data get storage weapons:tmp instance.skills.tertiary_points
        execute if data storage weapons:tmp TERTIARY_FILTER run scoreboard players operation @s f"weapons.skill.{skill_name}" += #value weapons.calc

# protection enchantments, read by weapons:health/hurt
for protection_id in PROTECTIONS:
    LEVEL_PATH = f'instance.enchantments[{{id:"{protection_id}"}}].level'
    execute store result score #value weapons.calc run data get storage weapons:tmp LEVEL_PATH
    scoreboard players operation @s f"weapons.protection.{protection_id}" += #value weapons.calc

function weapons:instance/defaults
data modify storage weapons:tmp piece set from storage weapons:tmp instance.element
function weapons:player/piece
