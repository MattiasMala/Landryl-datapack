execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/316
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/315
execute if score #landed weapons.calc matches 1 at @e[tag=weapons.target, sort=nearest, limit=1] run function weapons:impact/hit/3
