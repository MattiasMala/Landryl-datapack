scoreboard players operation #me weapons.calc = @s weapons.pid
execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.a.wave_hit = #me weapons.calc run scoreboard players set @s weapons.a.wave_hit 0
execute rotated ~ 0 positioned ^ ^ ^1 run function weapons:ability/hasta/tidal_wave/roll/nested_execute_0
execute rotated ~ 0 positioned ^ ^ ^5 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/281
execute rotated ~ 0 positioned ^ ^ ^15 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/281
playsound minecraft:entity.player.splash.high_speed player @a ~ ~ ~ 1 0.6
playsound minecraft:ambient.underwater.enter player @a ~ ~ ~ 1 0.8
function weapons:impact/hit/73
