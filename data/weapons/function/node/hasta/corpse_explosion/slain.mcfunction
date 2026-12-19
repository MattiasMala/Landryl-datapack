execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.hasta.corpse_explosion matches 1.. if score @s weapons.attack matches 6 run function weapons:node/hasta/corpse_explosion/prime
