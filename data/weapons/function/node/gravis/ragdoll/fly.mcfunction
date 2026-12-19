scoreboard players set #moved weapons.calc 0
execute rotated ~ 0 positioned ^ ^ ^0.75 if block ~ ~0.5 ~ #weapons:passable run function weapons:node/gravis/ragdoll/step
execute if score #moved weapons.calc matches 0 run function weapons:node/gravis/ragdoll/stop
