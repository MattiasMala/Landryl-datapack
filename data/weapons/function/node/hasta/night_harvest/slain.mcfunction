execute unless predicate weapons:node/hasta/night_harvest run return 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.hasta.night_harvest matches 1.. if score @s weapons.attack matches 6 run function weapons:node/hasta/night_harvest/gather
