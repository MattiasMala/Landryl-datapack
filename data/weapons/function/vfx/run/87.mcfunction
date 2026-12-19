scoreboard players operation #owner weapons.calc = @s weapons.vfx.owner
execute as @a if score @s weapons.pid = #owner weapons.calc run tag @s add weapons.vfx_owner
execute unless entity @a[tag=weapons.vfx_owner] run return run kill @s
execute at @a[tag=weapons.vfx_owner, limit=1] run tp @s ~ ~ ~
tag @a[tag=weapons.vfx_owner] remove weapons.vfx_owner
execute if score @s weapons.vfx.age matches 1 run item modify entity @s contents weapons:vfx/frame_4
execute if score @s weapons.vfx.age matches 2 run item modify entity @s contents weapons:vfx/frame_3
execute if score @s weapons.vfx.age matches 3 run item modify entity @s contents weapons:vfx/frame_2
execute if score @s weapons.vfx.age matches 4 run item modify entity @s contents weapons:vfx/frame_1
execute if score @s weapons.vfx.age matches 5 run item modify entity @s contents weapons:vfx/frame_0
execute if score @s weapons.vfx.age matches 6.. run kill @s
