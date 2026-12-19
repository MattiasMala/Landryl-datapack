execute if score @s weapons.vfx.age matches 1 run data modify entity @s {} merge from entity @s item.components."minecraft:custom_data".grow
scoreboard players operation #owner weapons.calc = @s weapons.vfx.owner
execute as @a if score @s weapons.pid = #owner weapons.calc run tag @s add weapons.vfx_owner
execute unless entity @a[tag=weapons.vfx_owner] run return run kill @s
execute at @a[tag=weapons.vfx_owner, limit=1] run tp @s ~ ~ ~ ~ 0
tag @a[tag=weapons.vfx_owner] remove weapons.vfx_owner
scoreboard players operation #frame_tick weapons.calc = @s weapons.vfx.age
scoreboard players set #t weapons.calc 2
scoreboard players operation #frame_tick weapons.calc %= #t weapons.calc
execute if score @s weapons.vfx.age matches 5.. run kill @s
