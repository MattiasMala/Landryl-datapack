scoreboard players operation #me weapons.calc = @s weapons.pid
scoreboard players set #count weapons.calc 0
execute as @e[distance=..48, tag=weapons.marked] if score @s weapons.a.challenged matches 1.. if score @s weapons.a.challenged.by = #me weapons.calc run scoreboard players add #count weapons.calc 1
execute if score #count weapons.calc matches 9.. run scoreboard players set #count weapons.calc 8
scoreboard players operation @s weapons.a.defied = #count weapons.calc
