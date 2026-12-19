execute if entity @s[gamemode=spectator] run return 0
execute if score @s weapons.channel matches 1.. run return 0
scoreboard players operation @s weapons.cast = #ability weapons.calc
scoreboard players operation @s weapons.cast_real = #cast_real weapons.calc
scoreboard players operation @s weapons.cast_key = #key weapons.calc
scoreboard players set #key weapons.calc 0
scoreboard players set @s weapons.cast_t 10
return 1
