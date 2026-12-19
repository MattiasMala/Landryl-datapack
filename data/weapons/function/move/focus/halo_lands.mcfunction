execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/13
execute positioned ~ ~-0.6 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/338
execute as @a[tag=weapons.owner, limit=1] run function weapons:node/focus/lantern/light
