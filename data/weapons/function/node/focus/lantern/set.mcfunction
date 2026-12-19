setblock ~ ~ ~ minecraft:light
execute align xyz positioned ~0.5 ~0.5 ~0.5 summon minecraft:marker run function weapons:node/focus/lantern/mark
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/58
