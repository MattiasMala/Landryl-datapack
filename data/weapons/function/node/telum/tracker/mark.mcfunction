execute as @e[tag=weapons.target] unless score @s weapons.a.tracked matches 1.. run scoreboard players set @s weapons.a.tracked_first 1
scoreboard players set @e[tag=weapons.target] weapons.a.tracked 200
scoreboard players operation @e[tag=weapons.target] weapons.a.tracked.by = @s weapons.pid
tag @e[tag=weapons.target] add weapons.marked
execute as @e[tag=weapons.target] at @s run function weapons:node/telum/tracker/mark/nested_execute_0
