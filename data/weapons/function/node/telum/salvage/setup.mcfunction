tag @s add weapons.salvage
execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 6
execute at @s run function weapons:terrain/ground
function weapons:vfx/set/341
