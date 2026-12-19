scoreboard players set #free weapons.calc 0
execute rotated ~ 0 positioned ^ ^0.5 ^2.5 if block ~ ~ ~ #weapons:passable run scoreboard players set #free weapons.calc 1
execute if score #free weapons.calc matches 1 rotated ~ 0 positioned ^ ^0.5 ^2.5 run function weapons:ability/hasta/spearfield/lay
execute if score #free weapons.calc matches 0 run function weapons:ability/hasta/spearfield/lay
playsound minecraft:item.trident.hit_ground player @a ~ ~ ~ 0.9 0.7
