execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 12
execute at @s run function weapons:ability/look/drop
function weapons:vfx/set/159
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/160
