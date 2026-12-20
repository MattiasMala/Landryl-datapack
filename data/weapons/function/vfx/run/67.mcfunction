scoreboard players operation #frame_tick weapons.calc = @s weapons.vfx.age
scoreboard players set #t weapons.calc 3
scoreboard players operation #frame_tick weapons.calc %= #t weapons.calc
execute if score #frame_tick weapons.calc matches 1 run item modify entity @s contents weapons:vfx/frame_1
execute if score #frame_tick weapons.calc matches 2 run item modify entity @s contents weapons:vfx/frame_2
execute if score #frame_tick weapons.calc matches 0 run item modify entity @s contents weapons:vfx/frame_0
execute at @s run particle minecraft:dust{color: [0.29d, 0.659d, 0.941d], scale: 1.0d} ~ ~ ~ 0.1 0.1 0.1 0 1 force
