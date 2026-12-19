execute as @a[tag=weapons.master, limit=1] if score @s weapons.node.hasta.soaked matches 1.. if score @s weapons.attack matches 6 run function weapons:node/hasta/soaked/leave
