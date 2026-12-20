execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 6
execute at @s run function weapons:terrain/ground
function weapons:vfx/set/90
execute at @s run function weapons:ability/focus/sanctuary/setup/nested_execute_0
