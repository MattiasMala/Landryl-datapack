tag @s add weapons.scorch
execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 12
execute at @s run function weapons:ability/look/drop
function weapons:vfx/set/326
