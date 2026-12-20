execute if score @s weapons.vfx.age matches 1 run data modify entity @s {} merge from entity @s item.components."minecraft:custom_data".grow
scoreboard players operation #owner weapons.calc = @s weapons.vfx.owner
execute as @a if score @s weapons.pid = #owner weapons.calc run tag @s add weapons.vfx_owner
execute unless entity @a[tag=weapons.vfx_owner] run return run kill @s
execute at @a[tag=weapons.vfx_owner, limit=1] run tp @s ~ ~ ~
tag @a[tag=weapons.vfx_owner] remove weapons.vfx_owner
execute if score @s weapons.vfx.age matches 5 run item modify entity @s contents weapons:vfx/frame_1
execute if score @s weapons.vfx.age matches 10 run item modify entity @s contents weapons:vfx/frame_2
execute if score @s weapons.vfx.age matches 15 run item modify entity @s contents weapons:vfx/frame_3
execute at @s run tp @s ~ ~ ~ ~6 ~
execute if score @s weapons.vfx.age matches 21.. run kill @s
