execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 12
execute at @s run function weapons:ability/look/drop
tag @s add weapons.bloodbath
function weapons:vfx/set/217
