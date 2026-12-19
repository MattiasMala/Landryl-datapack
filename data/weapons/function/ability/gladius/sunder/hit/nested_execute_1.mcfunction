execute store result score #vfx.pick weapons.calc run random value 0..2
execute if score #vfx.pick weapons.calc matches 0 unless score #displays weapons.option matches 0 rotated ~ ~ summon minecraft:item_display run function weapons:vfx/new/122
execute if score #vfx.pick weapons.calc matches 1 unless score #displays weapons.option matches 0 rotated ~ ~ summon minecraft:item_display run function weapons:vfx/new/123
execute if score #vfx.pick weapons.calc matches 2 unless score #displays weapons.option matches 0 rotated ~ ~ summon minecraft:item_display run function weapons:vfx/new/124
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/125
