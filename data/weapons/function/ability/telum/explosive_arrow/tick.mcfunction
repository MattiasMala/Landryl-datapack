particle minecraft:smoke ~ ~0.2 ~ 0.05 0.05 0.05 0.01 1
execute unless score @s weapons.t.target matches 1.. run return 0
scoreboard players operation #seek weapons.calc = @s weapons.t.target
execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.eid = #seek weapons.calc run tag @s add weapons.sought
execute at @e[tag=weapons.sought, limit=1] run tp @s ~ ~1.2 ~
tag @e[tag=weapons.sought] remove weapons.sought
