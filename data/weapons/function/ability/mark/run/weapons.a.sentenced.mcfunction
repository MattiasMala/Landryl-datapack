execute if score @s weapons.a.sentenced matches 1 run function weapons:ability/acies/death_sentence/fall
scoreboard players remove @s weapons.a.sentenced 1
execute if score @s weapons.a.sentenced matches 1.. run scoreboard players set #marked weapons.calc 1
