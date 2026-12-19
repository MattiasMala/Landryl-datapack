execute unless predicate weapons:riding run return run kill @s
execute if score @s weapons.vfx.age matches 1 run item modify entity @s contents weapons:vfx/frame_1
execute if score @s weapons.vfx.age matches 2 run item modify entity @s contents weapons:vfx/frame_2
execute if score @s weapons.vfx.age matches 3 run item modify entity @s contents weapons:vfx/frame_3
execute if score @s weapons.vfx.age matches 4 run item modify entity @s contents weapons:vfx/frame_4
execute if score @s weapons.vfx.age matches 5.. run kill @s
