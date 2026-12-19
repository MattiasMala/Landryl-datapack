scoreboard players set #salvage.on weapons.calc 0
execute as @a[tag=weapons.master, limit=1] if score @s weapons.node.telum.salvage matches 1.. if score @s weapons.attack matches 2 run scoreboard players set #salvage.on weapons.calc 1
execute unless score #salvage.on weapons.calc matches 1 run return 0
execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/salvage/drop
