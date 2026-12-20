execute if score @s weapons.vfx.age matches 1 run data modify entity @s {} merge from entity @s item.components."minecraft:custom_data".grow
scoreboard players operation #owner weapons.calc = @s weapons.vfx.owner
execute as @a if score @s weapons.pid = #owner weapons.calc run tag @s add weapons.vfx_owner
execute unless entity @a[tag=weapons.vfx_owner] run return run kill @s
execute at @a[tag=weapons.vfx_owner, limit=1] run tp @s ~ ~ ~
tag @a[tag=weapons.vfx_owner] remove weapons.vfx_owner
scoreboard players operation #frame_tick weapons.calc = @s weapons.vfx.age
scoreboard players set #t weapons.calc 8
scoreboard players operation #frame_tick weapons.calc %= #t weapons.calc
execute if score #frame_tick weapons.calc matches 2 run item modify entity @s contents weapons:vfx/frame_1
execute if score #frame_tick weapons.calc matches 4 run item modify entity @s contents weapons:vfx/frame_2
execute if score #frame_tick weapons.calc matches 6 run item modify entity @s contents weapons:vfx/frame_3
execute if score #frame_tick weapons.calc matches 0 run item modify entity @s contents weapons:vfx/frame_0
execute if score @s weapons.vfx.age matches 60.. run kill @s
