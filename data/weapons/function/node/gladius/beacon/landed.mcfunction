scoreboard players set #beacon weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.gladius.beacon matches 1.. if score @s weapons.attack matches 4 run scoreboard players set #beacon weapons.calc 1
execute unless score #beacon weapons.calc matches 1 run return 0
execute as @a[tag=weapons.owner, limit=1] run function weapons:node/gladius/beacon/plant
