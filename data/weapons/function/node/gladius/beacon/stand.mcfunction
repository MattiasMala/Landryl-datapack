execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 6
execute at @s run function weapons:terrain/ground
function weapons:vfx/set/165
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/166
