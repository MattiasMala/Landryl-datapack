execute store result score @s weapons.a.wall_kick_y run data get entity @s Pos[1] 10
execute if entity @s[predicate=weapons:on_ground] run scoreboard players set @s weapons.a.wall_kick_done 0
execute if entity @s[predicate=weapons:airborne] run function weapons:node/gladius/wall_kick/try
scoreboard players operation @s weapons.a.wall_kick_prev = @s weapons.a.wall_kick_y
