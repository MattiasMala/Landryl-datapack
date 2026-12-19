execute if score @s weapons.a.gripped matches 1 run function weapons:ability/hasta/death_grip/freed
scoreboard players remove @s weapons.a.gripped 1
execute if score @s weapons.a.gripped matches 1.. run scoreboard players set #marked weapons.calc 1
