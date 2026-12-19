function weapons:ability/focus/flame_wall/burn
execute if score @s weapons.a.burning matches 1 run function weapons:ability/focus/flame_wall/quench
scoreboard players remove @s weapons.a.burning 1
execute if score @s weapons.a.burning matches 1.. run scoreboard players set #marked weapons.calc 1
