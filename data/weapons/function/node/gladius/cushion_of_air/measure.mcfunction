execute store result score @s weapons.a.cushion_of_air_y run data get entity @s Pos[1] 1
execute if entity @s[predicate=weapons:on_ground] run function weapons:node/gladius/cushion_of_air/grounded
execute unless entity @s[predicate=weapons:on_ground] run function weapons:node/gladius/cushion_of_air/aloft
