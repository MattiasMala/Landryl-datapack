# Inputs of weapons:combat/damage from the copy in weapons:tmp instance, its effective
# substats (weapons:tmp effective, from compute) and its enchantments: for the tooltip DPS.
from landryl.combat import DAMAGE_INPUTS
from landryl.identifications import DAMAGE_TYPES

for input_key in DAMAGE_INPUTS:
    scoreboard players set f"#in.{input_key}" weapons.calc 0
function weapons:combat/inputs/item_stats with storage weapons:tmp instance
for elem in DAMAGE_TYPES:
    scoreboard players set f"#in.min.{elem}" weapons.calc 0
    scoreboard players set f"#in.max.{elem}" weapons.calc 0
    MIN_PATH = f"instance.damage.{elem}.min"
    MAX_PATH = f"instance.damage.{elem}.max"
    execute if data storage weapons:tmp MIN_PATH store result score f"#in.min.{elem}" weapons.calc run data get storage weapons:tmp MIN_PATH
    execute if data storage weapons:tmp MAX_PATH store result score f"#in.max.{elem}" weapons.calc run data get storage weapons:tmp MAX_PATH
# Sharpness and Power levels (an enchantment can be in one slot only)
scoreboard players set #in.sharp weapons.calc 0
for sharp_id in ["sharpness", "power"]:
    LEVEL_PATH = f'instance.enchantments[{{id:"{sharp_id}"}}].level'
    execute if data storage weapons:tmp LEVEL_PATH store result score #level weapons.calc run data get storage weapons:tmp LEVEL_PATH
    execute if data storage weapons:tmp LEVEL_PATH run scoreboard players operation #in.sharp weapons.calc += #level weapons.calc
# the weapon alone: one piece of each of its damage types
for elem in DAMAGE_TYPES:
    scoreboard players set f"#in.pieces.{elem}" weapons.calc 1
