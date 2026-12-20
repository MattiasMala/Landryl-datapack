execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 6
execute at @s run function weapons:terrain/ground
tag @s add weapons.bloodbath
function weapons:vfx/set/223
