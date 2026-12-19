scoreboard players operation #me weapons.calc = @s weapons.pid
execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.a.herd_hit = #me weapons.calc run scoreboard players set @s weapons.a.herd_hit 0
execute rotated ~ 0 positioned ^-2.4 ^ ^-1 run function weapons:ability/telum/stampede/charge/nested_execute_0
execute rotated ~ 0 positioned ^ ^ ^-1 run function weapons:ability/telum/stampede/charge/nested_execute_1
execute rotated ~ 0 positioned ^2.4 ^ ^-1 run function weapons:ability/telum/stampede/charge/nested_execute_2
playsound minecraft:entity.wolf.howl player @a ~ ~ ~ 1 0.8
playsound minecraft:entity.ravager.step player @a ~ ~ ~ 1 0.6
function weapons:impact/hit/23
