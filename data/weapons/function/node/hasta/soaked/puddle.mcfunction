execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 12
execute at @s run function weapons:ability/look/drop
tag @s add weapons.puddle
function weapons:vfx/set/289
