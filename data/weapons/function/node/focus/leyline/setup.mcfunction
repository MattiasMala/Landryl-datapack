tag @s add weapons.node.leyline
execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 6
execute at @s run function weapons:terrain/ground
function weapons:vfx/set/114
