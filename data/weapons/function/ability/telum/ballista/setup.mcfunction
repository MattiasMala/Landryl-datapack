tag @s add weapons.ballista
execute rotated ~ 0 positioned ^ ^0.5 ^2 if predicate weapons:free run tp @s ~ ~ ~
execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 6
execute at @s run function weapons:terrain/ground
function weapons:vfx/set/314
