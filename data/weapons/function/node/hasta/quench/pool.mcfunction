scoreboard players set #quench.on weapons.calc 0
execute as @a[tag=weapons.master, limit=1] if score @s weapons.node.hasta.quench matches 1.. if score @s weapons.attack matches 6 run scoreboard players set #quench.on weapons.calc 1
execute unless score #quench.on weapons.calc matches 1 run return 0
execute positioned ~ ~ ~ run function weapons:node/hasta/quench/touch
execute positioned ~2 ~ ~ run function weapons:node/hasta/quench/touch
execute positioned ~-2 ~ ~ run function weapons:node/hasta/quench/touch
execute positioned ~ ~ ~2 run function weapons:node/hasta/quench/touch
execute positioned ~ ~ ~-2 run function weapons:node/hasta/quench/touch
execute as @e[distance=..2.5, type=!#weapons:not_target, type=!player, tag=!weapons.thing] run data modify entity @s Fire set value 0s
