scoreboard players operation #frame_tick weapons.calc = @s weapons.vfx.age
scoreboard players set #t weapons.calc 15
scoreboard players operation #frame_tick weapons.calc %= #t weapons.calc
execute if score #frame_tick weapons.calc matches 3 run item modify entity @s contents weapons:vfx/frame_1
execute if score #frame_tick weapons.calc matches 6 run item modify entity @s contents weapons:vfx/frame_2
execute if score #frame_tick weapons.calc matches 9 run item modify entity @s contents weapons:vfx/frame_3
execute if score #frame_tick weapons.calc matches 12 run item modify entity @s contents weapons:vfx/frame_4
execute if score #frame_tick weapons.calc matches 0 run item modify entity @s contents weapons:vfx/frame_0
