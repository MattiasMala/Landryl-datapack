execute unless score @s weapons.eid matches 1.. run function weapons:move/new_eid
tag @s add weapons.vfx_mount
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/215
tag @s remove weapons.vfx_mount
