execute if score @s weapons.vfx.age matches 1 run data modify entity @s {} merge from entity @s item.components."minecraft:custom_data".grow
execute if score @s weapons.vfx.age matches 2 run item modify entity @s contents weapons:vfx/frame_1
execute if score @s weapons.vfx.age matches 4 run item modify entity @s contents weapons:vfx/frame_2
execute if score @s weapons.vfx.age matches 6 run item modify entity @s contents weapons:vfx/frame_3
execute if score @s weapons.vfx.age matches 8 run item modify entity @s contents weapons:vfx/frame_4
execute if score @s weapons.vfx.age matches 10 run item modify entity @s contents weapons:vfx/frame_5
execute if score @s weapons.vfx.age matches 12.. run kill @s
