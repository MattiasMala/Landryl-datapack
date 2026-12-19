execute on passengers run kill @s[tag=weapons.icon.challenged]
tag @s add weapons.vfx_mount
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/183
tag @s remove weapons.vfx_mount
damage @s 0 weapons:taunt by @a[tag=weapons.daring, limit=1]
