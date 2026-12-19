function weapons:node/telum/tracker/found
scoreboard players remove @s weapons.a.tracked 1
execute if score @s weapons.a.tracked matches 1.. run scoreboard players set #marked weapons.calc 1
