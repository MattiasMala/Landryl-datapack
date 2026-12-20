execute if score #rise weapons.calc >= #rise.most weapons.calc run return 0
execute positioned ~ ~1 ~ unless predicate weapons:free run return 0
tp @s ~ ~0.5 ~
scoreboard players add #rise weapons.calc 1
execute at @s run function weapons:terrain/rise
