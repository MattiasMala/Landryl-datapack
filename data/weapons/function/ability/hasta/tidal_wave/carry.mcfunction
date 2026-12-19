scoreboard players set #mael weapons.calc 0
execute as @a if score @s weapons.pid = #owner weapons.calc if score @s weapons.node.hasta.maelstrom matches 1.. if score @s weapons.attack matches 6 run scoreboard players set #mael weapons.calc 1
execute if score #mael weapons.calc matches 1 run return run function weapons:node/hasta/maelstrom/drag
execute at @s rotated as @e[tag=weapons.wave, distance=..7, sort=nearest, limit=1] positioned ^ ^0.5 ^1.0 if block ~ ~ ~ #weapons:passable run tp @s ~ ~-0.5 ~
