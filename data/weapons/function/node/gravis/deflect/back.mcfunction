execute store result entity @s Motion[0] double -0.001 run data get entity @s Motion[0] 1000
execute store result entity @s Motion[1] double -0.001 run data get entity @s Motion[1] 1000
execute store result entity @s Motion[2] double -0.001 run data get entity @s Motion[2] 1000
data modify entity @s Owner set from entity @a[tag=weapons.deflecting, limit=1] UUID
tag @s add weapons.deflect.done
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/229
