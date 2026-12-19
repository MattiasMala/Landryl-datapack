execute on passengers run kill @s[tag=weapons.icon.sniper]
tag @s add weapons.vfx_mount
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/293
tag @s remove weapons.vfx_mount
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/294
