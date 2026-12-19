execute unless entity @e[tag=weapons.target] run return 0
scoreboard players operation #s.factor weapons.calc += #s.factor weapons.calc
scoreboard players remove @s weapons.a.cry 1
execute at @e[tag=weapons.target, limit=1] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/176
execute if score @s weapons.a.cry matches ..0 run function weapons:ability/gravis/intimidating_cry/spent
