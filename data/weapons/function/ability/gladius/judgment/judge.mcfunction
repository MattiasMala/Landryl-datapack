scoreboard players set @e[tag=weapons.target] weapons.a.judged 160
scoreboard players operation @e[tag=weapons.target] weapons.a.judged.by = @s weapons.pid
tag @e[tag=weapons.target] add weapons.marked
execute as @e[tag=weapons.target] at @s run function weapons:ability/gladius/judgment/judge/nested_execute_0
