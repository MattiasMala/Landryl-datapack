particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0.2 6
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/56
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/87
kill @s
