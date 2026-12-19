execute as @a if score @s weapons.pid = #owner weapons.calc run tag @s add weapons.mael
execute positioned as @a[tag=weapons.mael, limit=1] run function weapons:node/hasta/maelstrom/drag/nested_execute_0
tag @a[tag=weapons.mael] remove weapons.mael
particle minecraft:splash ~ ~0.5 ~ 0.3 0.2 0.3 0 4
