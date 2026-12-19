execute if score @s weapons.a.rubble_crash matches 1 run function weapons:node/gravis/rubble/crash
scoreboard players remove @s weapons.a.rubble_crash 1
execute if score @s weapons.a.rubble_crash matches 1.. run scoreboard players set #marked weapons.calc 1
