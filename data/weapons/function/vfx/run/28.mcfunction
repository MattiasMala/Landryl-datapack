scoreboard players operation #frame_tick weapons.calc = @s weapons.vfx.age
scoreboard players set #t weapons.calc 8
scoreboard players operation #frame_tick weapons.calc %= #t weapons.calc
execute if score #frame_tick weapons.calc matches 2 run item modify entity @s contents weapons:vfx/frame_1
execute if score #frame_tick weapons.calc matches 4 run item modify entity @s contents weapons:vfx/frame_2
execute if score #frame_tick weapons.calc matches 6 run item modify entity @s contents weapons:vfx/frame_3
execute if score #frame_tick weapons.calc matches 0 run item modify entity @s contents weapons:vfx/frame_0
execute at @s run particle minecraft:dust{color: [0.706d, 0.549d, 0.973d], scale: 1.0d} ~ ~ ~ 0.1 0.1 0.1 0 1 force
