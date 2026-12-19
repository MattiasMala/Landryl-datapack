scoreboard players set @e[tag=weapons.crossing] weapons.a.burning 60
scoreboard players operation @e[tag=weapons.crossing] weapons.a.burning.by = @s weapons.pid
tag @e[tag=weapons.crossing] add weapons.marked
execute as @e[tag=weapons.crossing] at @s run function weapons:ability/focus/flame_wall/scorch/nested_execute_0
tag @e[tag=weapons.crossing] remove weapons.crossing
