scoreboard players set #wave.stopped weapons.calc 0
execute at @s unless function weapons:terrain/crawl/1000 run scoreboard players set #wave.stopped weapons.calc 1
execute at @s run particle minecraft:splash ~ ~1 ~ 3 0.6 0.4 0 30 force
execute at @s run particle minecraft:bubble_pop ~ ~0.5 ~ 3 0.3 0.4 0.05 8 force
scoreboard players operation #owner weapons.calc = @s weapons.t.owner
execute at @s positioned ^-4 ^ ^ as @e[distance=..1.6, type=!#weapons:not_target, type=!player, tag=!weapons.thing] unless score @s weapons.a.wave_hit = #owner weapons.calc run tag @s add weapons.target
execute at @s positioned ^-2 ^ ^ as @e[distance=..1.6, type=!#weapons:not_target, type=!player, tag=!weapons.thing] unless score @s weapons.a.wave_hit = #owner weapons.calc run tag @s add weapons.target
execute at @s positioned ^ ^ ^ as @e[distance=..1.6, type=!#weapons:not_target, type=!player, tag=!weapons.thing] unless score @s weapons.a.wave_hit = #owner weapons.calc run tag @s add weapons.target
execute at @s positioned ^2 ^ ^ as @e[distance=..1.6, type=!#weapons:not_target, type=!player, tag=!weapons.thing] unless score @s weapons.a.wave_hit = #owner weapons.calc run tag @s add weapons.target
execute at @s positioned ^4 ^ ^ as @e[distance=..1.6, type=!#weapons:not_target, type=!player, tag=!weapons.thing] unless score @s weapons.a.wave_hit = #owner weapons.calc run tag @s add weapons.target
execute at @s run function weapons:ability/hasta/tidal_wave/flow/nested_execute_0
execute if entity @e[tag=weapons.target] at @s run function weapons:ability/hasta/tidal_wave/crash
execute at @s as @e[distance=..7, type=!#weapons:not_target, type=!player, tag=!weapons.thing] if score @s weapons.a.wave_hit = #owner weapons.calc run function weapons:ability/hasta/tidal_wave/carry
function weapons:node/hasta/soaked/wave
function weapons:node/hasta/undertow/check
function weapons:node/hasta/quench/wave
