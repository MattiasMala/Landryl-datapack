execute unless score #p.pet weapons.calc matches 0 run return 0
execute store result score #high.y weapons.calc run data get entity @s Pos[1] 1
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.telum.high_ground matches 1.. if score @s weapons.attack matches 2 run function weapons:node/telum/high_ground/scale
