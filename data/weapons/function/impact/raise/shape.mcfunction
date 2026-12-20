execute if block ~ ~-1 ~ #minecraft:stairs[facing=east] run tp @s ~ ~ ~ 180 0
execute if block ~ ~-1 ~ #minecraft:stairs[facing=south] run tp @s ~ ~ ~ -90 0
execute if block ~ ~-1 ~ #minecraft:stairs[facing=west] run tp @s ~ ~ ~ 0 0
execute if block ~ ~-1 ~ #minecraft:stairs[facing=north] run tp @s ~ ~ ~ 90 0
execute if block ~ ~-1 ~ #minecraft:stairs[half=top] run tag @s add weapons.flipped
execute if block ~ ~-1 ~ #minecraft:slabs[type=top] run tag @s add weapons.flipped
execute if entity @s[tag=weapons.flipped] run data modify entity @s transformation.right_rotation set value [1.0f, 0.0f, 0.0f, 0.0f]
