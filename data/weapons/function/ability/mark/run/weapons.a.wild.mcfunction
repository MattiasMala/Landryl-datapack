function weapons:node/telum/wild_call/drive
execute if score @s weapons.a.wild matches 1 run function weapons:node/telum/wild_call/free
scoreboard players remove @s weapons.a.wild 1
execute if score @s weapons.a.wild matches 1.. run scoreboard players set #marked weapons.calc 1
