execute as @a[tag=weapons.master, limit=1] unless score @s weapons.node.hasta.unhallowed_ground matches 1.. run return 0
execute as @a[tag=weapons.master, limit=1] unless score @s weapons.attack matches 6 run return 0
execute as @a[tag=weapons.master, limit=1] run function weapons:node/hasta/unhallowed_ground/stain
