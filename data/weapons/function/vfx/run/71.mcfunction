execute if score @s weapons.vfx.age matches 1 run data modify entity @s {} merge from entity @s item.components."minecraft:custom_data".grow
scoreboard players operation #frame_tick weapons.calc = @s weapons.vfx.age
scoreboard players set #t weapons.calc 9
scoreboard players operation #frame_tick weapons.calc %= #t weapons.calc
execute if score #frame_tick weapons.calc matches 3 run item modify entity @s contents weapons:vfx/frame_1
execute if score #frame_tick weapons.calc matches 6 run item modify entity @s contents weapons:vfx/frame_2
execute if score #frame_tick weapons.calc matches 0 run item modify entity @s contents weapons:vfx/frame_0
execute if score @s weapons.vfx.age matches 34.. run kill @s
