execute unless entity @e[type=minecraft:marker, tag=weapons.quench_stone, limit=1] run return 0
execute store result score #now weapons.calc run time query gametime
execute as @e[type=minecraft:marker, tag=weapons.quench_stone] at @s run function weapons:node/hasta/quench/watch
