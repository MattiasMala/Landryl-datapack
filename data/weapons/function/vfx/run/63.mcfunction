scoreboard players operation #frame_tick weapons.calc = @s weapons.vfx.age
scoreboard players set #t weapons.calc 6
scoreboard players operation #frame_tick weapons.calc %= #t weapons.calc
execute if score #frame_tick weapons.calc matches 3 run item modify entity @s contents weapons:vfx/frame_1
execute if score #frame_tick weapons.calc matches 0 run item modify entity @s contents weapons:vfx/frame_0
execute at @s run particle minecraft:dust{color: [0.627d, 0.439d, 0.941d], scale: 1.0d} ~ ~ ~ 0.1 0.1 0.1 0 1 force
