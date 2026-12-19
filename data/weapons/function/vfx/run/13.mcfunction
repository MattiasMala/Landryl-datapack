execute unless predicate weapons:riding run return run kill @s
execute if score @s weapons.vfx.age matches 3 run item modify entity @s contents weapons:vfx/frame_1
execute if score @s weapons.vfx.age matches 6 run item modify entity @s contents weapons:vfx/frame_2
execute if score @s weapons.vfx.age matches 9 run item modify entity @s contents weapons:vfx/frame_1
execute if score @s weapons.vfx.age matches 12 run item modify entity @s contents weapons:vfx/frame_2
execute if score @s weapons.vfx.age matches 15 run item modify entity @s contents weapons:vfx/frame_1
execute if score @s weapons.vfx.age matches 18 run item modify entity @s contents weapons:vfx/frame_2
execute if score @s weapons.vfx.age matches 21 run item modify entity @s contents weapons:vfx/frame_1
execute if score @s weapons.vfx.age matches 24 run item modify entity @s contents weapons:vfx/frame_2
execute if score @s weapons.vfx.age matches 27 run item modify entity @s contents weapons:vfx/frame_1
execute if score @s weapons.vfx.age matches 30.. run kill @s
