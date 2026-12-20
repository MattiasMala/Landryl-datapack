function weapons:ability/gladius/sunder/watch
scoreboard players remove @s weapons.a.sundered 1
execute if score @s weapons.a.sundered matches 1.. run scoreboard players set #marked weapons.calc 1
