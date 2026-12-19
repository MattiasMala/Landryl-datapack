particle minecraft:witch ~ ~1 ~ 0.25 0.5 0.25 0.01 1
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 10
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 1 run return 0
scoreboard players operation #lure weapons.calc = @s weapons.t.a
tag @s add weapons.luring
execute as @e[distance=..16, type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] unless score @s weapons.a.lured = #lure weapons.calc run function weapons:ability/focus/blink/drawn
tag @s remove weapons.luring
