execute if score @s weapons.a.cushion_of_air_up matches 1 run function weapons:node/gladius/cushion_of_air/landed
scoreboard players set @s weapons.a.cushion_of_air_up 0
scoreboard players operation @s weapons.a.cushion_of_air_peak = @s weapons.a.cushion_of_air_y
