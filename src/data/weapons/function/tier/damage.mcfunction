# The held weapon changed tier (weapons:tmp instance and the new model): its base damage becomes
# the category's for the new tier at the copy's attack speed (model.curve, landryl/weapon.py
# category_damage), split evenly between the damage types it has, rounded like the definitions.
from landryl.identifications import DAMAGE_TYPES

scoreboard players set #count weapons.calc 0
for damage_element in DAMAGE_TYPES:
    execute if data storage weapons:tmp f"instance.damage.{damage_element}" run scoreboard players add #count weapons.calc 1
execute if score #count weapons.calc matches 0 run return 0
execute store result storage weapons:tmp curve_args.speed int 1 run data get storage weapons:tmp instance.speed_tier
function weapons:tier/curve with storage weapons:tmp curve_args
# share of each type: (2 × value + count) / (2 × count) = value / count rounded half up
scoreboard players operation #half weapons.calc = #count weapons.calc
scoreboard players operation #half weapons.calc += #count weapons.calc
for bound in ["min", "max"]:
    BOUND_SCORE = f"#{bound}"
    scoreboard players operation BOUND_SCORE weapons.calc += BOUND_SCORE weapons.calc
    scoreboard players operation BOUND_SCORE weapons.calc += #count weapons.calc
    scoreboard players operation BOUND_SCORE weapons.calc /= #half weapons.calc
for damage_element in DAMAGE_TYPES:
    DAMAGE_PATH = f"instance.damage.{damage_element}"
    execute if data storage weapons:tmp DAMAGE_PATH store result storage weapons:tmp f"{DAMAGE_PATH}.min" int 1 run scoreboard players get #min weapons.calc
    execute if data storage weapons:tmp DAMAGE_PATH store result storage weapons:tmp f"{DAMAGE_PATH}.max" int 1 run scoreboard players get #max weapons.calc
tellraw @s [{text: "Base damage of this tier: ", color: "gray"}, {score: {name: "#min", objective: "weapons.calc"}, color: "white"}, {text: "-", color: "gray"}, {score: {name: "#max", objective: "weapons.calc"}, color: "white"}, {text: " per damage type.", color: "gray"}]
