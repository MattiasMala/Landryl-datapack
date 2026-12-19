execute if score @s weapons.a.d_sentenced matches 1 run function weapons:ability/acies/shadow_double/repeat/sentence_fall
scoreboard players remove @s weapons.a.d_sentenced 1
execute if score @s weapons.a.d_sentenced matches 1.. run scoreboard players set #marked weapons.calc 1
