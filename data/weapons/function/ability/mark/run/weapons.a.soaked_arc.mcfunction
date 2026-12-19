function weapons:node/hasta/soaked/conduct
scoreboard players remove @s weapons.a.soaked_arc 1
execute if score @s weapons.a.soaked_arc matches 1.. run scoreboard players set #marked weapons.calc 1
