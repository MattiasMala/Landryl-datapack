scoreboard players operation #lure weapons.calc = @s weapons.t.a
tag @s add weapons.luring
execute as @e[distance=..8, type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.companion] unless score @s weapons.a.lured = #lure weapons.calc run function weapons:ability/acies/shadow_double/drawn
tag @s remove weapons.luring
