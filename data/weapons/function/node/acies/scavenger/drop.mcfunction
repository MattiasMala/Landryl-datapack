scoreboard players set #scavenger.on weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.acies.scavenger matches 1.. if score @s weapons.attack matches 3 run scoreboard players set #scavenger.on weapons.calc 1
execute unless score #scavenger.on weapons.calc matches 1 run return 0
execute as @a[tag=weapons.owner, limit=1] run function weapons:node/acies/scavenger/leave
