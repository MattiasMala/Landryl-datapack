function weapons:ability/range/caster
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/far/195
function weapons:ability/range/caster
execute store result score #vfx.pick weapons.calc run random value 0..11
execute if score #vfx.pick weapons.calc matches 0 unless score #displays weapons.option matches 0 rotated ~ ~ summon minecraft:item_display run function weapons:vfx/far/196
execute if score #vfx.pick weapons.calc matches 1 unless score #displays weapons.option matches 0 rotated ~90 ~ summon minecraft:item_display run function weapons:vfx/far/196
execute if score #vfx.pick weapons.calc matches 2 unless score #displays weapons.option matches 0 rotated ~180 ~ summon minecraft:item_display run function weapons:vfx/far/196
execute if score #vfx.pick weapons.calc matches 3 unless score #displays weapons.option matches 0 rotated ~-90 ~ summon minecraft:item_display run function weapons:vfx/far/196
execute if score #vfx.pick weapons.calc matches 4 unless score #displays weapons.option matches 0 rotated ~ ~ summon minecraft:item_display run function weapons:vfx/far/197
execute if score #vfx.pick weapons.calc matches 5 unless score #displays weapons.option matches 0 rotated ~90 ~ summon minecraft:item_display run function weapons:vfx/far/197
execute if score #vfx.pick weapons.calc matches 6 unless score #displays weapons.option matches 0 rotated ~180 ~ summon minecraft:item_display run function weapons:vfx/far/197
execute if score #vfx.pick weapons.calc matches 7 unless score #displays weapons.option matches 0 rotated ~-90 ~ summon minecraft:item_display run function weapons:vfx/far/197
execute if score #vfx.pick weapons.calc matches 8 unless score #displays weapons.option matches 0 rotated ~ ~ summon minecraft:item_display run function weapons:vfx/far/198
execute if score #vfx.pick weapons.calc matches 9 unless score #displays weapons.option matches 0 rotated ~90 ~ summon minecraft:item_display run function weapons:vfx/far/198
execute if score #vfx.pick weapons.calc matches 10 unless score #displays weapons.option matches 0 rotated ~180 ~ summon minecraft:item_display run function weapons:vfx/far/198
execute if score #vfx.pick weapons.calc matches 11 unless score #displays weapons.option matches 0 rotated ~-90 ~ summon minecraft:item_display run function weapons:vfx/far/198
