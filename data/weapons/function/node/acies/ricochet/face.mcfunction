scoreboard players set #ricochet.hit weapons.calc 0
execute if score #ricochet.yabs weapons.calc matches ..89999 if block ~ ~ ~-1 #weapons:passable run scoreboard players set #ricochet.hit weapons.calc 1
execute if score #ricochet.yabs weapons.calc matches 90001.. if block ~ ~ ~1 #weapons:passable run scoreboard players set #ricochet.hit weapons.calc 1
execute unless score #ricochet.hit weapons.calc matches 1 run return 0
scoreboard players operation #ricochet.yaw weapons.calc *= #ricochet.minus weapons.calc
scoreboard players add #ricochet.yaw weapons.calc 180000
return run function weapons:node/acies/ricochet/turn
