tag @s add weapons.ballista
execute rotated ~ 0 positioned ^ ^0.5 ^2 if block ~ ~ ~ #weapons:passable run tp @s ~ ~ ~
execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 12
execute at @s run function weapons:ability/look/drop
function weapons:vfx/set/308
