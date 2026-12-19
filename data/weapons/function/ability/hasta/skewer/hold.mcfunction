scoreboard players operation #seek weapons.calc = @s weapons.t.target
execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.eid = #seek weapons.calc run tag @s add weapons.sought
execute as @e[tag=weapons.sought] run tp @s ~ ~-1 ~
tag @e[tag=weapons.sought] remove weapons.sought
