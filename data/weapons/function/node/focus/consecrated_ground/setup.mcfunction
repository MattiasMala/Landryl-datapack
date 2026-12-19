tag @s add weapons.lum.ground
execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 12
execute at @s run function weapons:ability/look/drop
function weapons:vfx/set/115
