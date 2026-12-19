execute store result score @s weapons.a.death_from_above_y run data get entity @s Pos[1] 1
execute if entity @s[predicate=weapons:on_ground] run scoreboard players operation @s weapons.a.death_from_above_peak = @s weapons.a.death_from_above_y
execute if score @s weapons.a.death_from_above_y > @s weapons.a.death_from_above_peak run scoreboard players operation @s weapons.a.death_from_above_peak = @s weapons.a.death_from_above_y
