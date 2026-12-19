execute unless score #p.knockback weapons.calc matches 1.. run return 0
execute if entity @s[tag=weapons.dummy] run return 0
scoreboard players set #mael weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.hasta.maelstrom matches 1.. if score @s weapons.attack matches 6 run scoreboard players set #mael weapons.calc 1
execute unless score #mael weapons.calc matches 1 run return 0
execute positioned as @a[tag=weapons.owner, limit=1] run function weapons:node/hasta/maelstrom/after/nested_execute_0
particle minecraft:splash ~ ~0.5 ~ 0.3 0.2 0.3 0 4
