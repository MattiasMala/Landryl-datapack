execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.gravis.bloodbath matches 1.. if score @s weapons.attack matches 5 run function weapons:node/gravis/bloodbath/spill
