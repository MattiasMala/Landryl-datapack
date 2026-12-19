scoreboard players set #ricochet.hit weapons.calc 0
execute if score #ricochet.pitch weapons.calc matches 1.. if block ~ ~1 ~ #weapons:passable run scoreboard players set #ricochet.hit weapons.calc 1
execute if score #ricochet.pitch weapons.calc matches ..-1 if block ~ ~-1 ~ #weapons:passable run scoreboard players set #ricochet.hit weapons.calc 1
execute unless score #ricochet.hit weapons.calc matches 1 run return 0
scoreboard players operation #ricochet.pitch weapons.calc *= #ricochet.minus weapons.calc
return run function weapons:node/acies/ricochet/turn
