execute unless score @s weapons.attack matches 4 run return 0
execute anchored eyes positioned ^ ^ ^1.5 anchored feet as @e[type=#minecraft:impact_projectiles, distance=..2.0] at @s run function weapons:node/gladius/cut_the_line/cut
