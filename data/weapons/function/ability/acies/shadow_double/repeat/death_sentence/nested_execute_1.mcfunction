execute on passengers run kill @s[tag=weapons.icon.d_sentenced]
tag @s add weapons.vfx_mount
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/44
tag @s remove weapons.vfx_mount
