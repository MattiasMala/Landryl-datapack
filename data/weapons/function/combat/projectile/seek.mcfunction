scoreboard players operation #home weapons.calc = @s weapons.p.home
execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.eid = #home weapons.calc run tag @s add weapons.sought
execute if entity @e[tag=weapons.sought] at @s run function weapons:combat/chest
tag @e[tag=weapons.sought] remove weapons.sought
