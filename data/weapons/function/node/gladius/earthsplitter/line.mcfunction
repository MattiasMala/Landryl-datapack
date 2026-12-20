tp @s ~ ~ ~ ~ ~
scoreboard players set #drop weapons.calc 6
function weapons:terrain/ground
execute at @s run function weapons:impact/hit/41
scoreboard players set #crawl.step weapons.calc 0
execute at @s run function weapons:node/gladius/earthsplitter/step
kill @s
