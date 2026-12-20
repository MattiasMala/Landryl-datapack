execute positioned ~ ~-1 ~ unless predicate weapons:free positioned ~ ~1 ~ run return run function weapons:terrain/ground/on
scoreboard players remove #drop weapons.calc 1
execute if score #drop weapons.calc matches ..0 positioned ~ ~-1 ~ run return run tp @s ~ ~ ~
execute positioned ~ ~-1 ~ run function weapons:terrain/ground/down
