# One point of the view line (0.5 blocks apart, 64 at most).
execute positioned ~-0.5 ~-0.5 ~-0.5 as @e[type=armor_stand, tag=weapons.dummy, dx=0, dy=0, dz=0, limit=1] run return run function weapons:combat/dummy/show
execute unless block ~ ~ ~ #weapons:passable run return 0
scoreboard players add #step weapons.calc 1
execute if score #step weapons.calc matches 64.. run return 0
execute positioned ^ ^ ^0.5 run function weapons:combat/dummy/ray
