execute if block ~ ~ ~ minecraft:fire run setblock ~ ~ ~ minecraft:air
execute if block ~ ~1 ~ minecraft:fire run setblock ~ ~1 ~ minecraft:air
execute if block ~ ~ ~ minecraft:lava run function weapons:node/hasta/quench/turn
execute positioned ~ ~-1 ~ if block ~ ~ ~ minecraft:lava run function weapons:node/hasta/quench/turn
