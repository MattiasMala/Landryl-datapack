# /function weapons:mastery/set {category: "acies", level: 10}: the player's mastery level of a
# weapon category (0 to MASTERY_MAX_LEVEL), for now set by hand; category "all" sets every one.
# Each level gives skill points for that category's skill tree (weapons:tree/*).
from landryl.tree import MASTERY_MAX_LEVEL, mastery_objective
from landryl.weapon import CATEGORIES

$scoreboard players set #level weapons.calc $(level)
execute unless score #level weapons.calc matches (0)..(MASTERY_MAX_LEVEL) run return run tellraw @s {text: f"The mastery level goes from 0 to {MASTERY_MAX_LEVEL}.", color: "red"}
$data modify storage weapons:tmp args set value {category: "$(category)"}
scoreboard players set #found weapons.calc 0
for category_name in CATEGORIES:
    MASTERY = mastery_objective(category_name)
    THIS_CATEGORY = f'args{{category:"{category_name}"}}'
    execute store success score #this weapons.calc if data storage weapons:tmp THIS_CATEGORY
    execute if data storage weapons:tmp args{category: "all"} run scoreboard players set #this weapons.calc 1
    execute if score #this weapons.calc matches 1 run scoreboard players operation @s MASTERY = #level weapons.calc
    execute if score #this weapons.calc matches 1 run scoreboard players set #found weapons.calc 1
execute if score #found weapons.calc matches 0 run return run tellraw @s {text: "The category is acies, gladius, gravis, hasta, telum, focus or all.", color: "red"}
$tellraw @s {text: "Mastery of $(category): level $(level).", color: "green"}
