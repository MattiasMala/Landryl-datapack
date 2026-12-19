execute unless score @s weapons.node.gravis.battering_ram matches 1.. run return 0
execute unless score @s weapons.attack matches 5 run return 0
execute if score @s weapons.a.battering_ram matches 1.. run return 0
execute rotated ~ 0 positioned ^ ^1.2 ^1.1 if block ~ ~ ~ #weapons:passable run return 0
scoreboard players set @s weapons.a.battering_ram 1
execute rotated ~ 0 positioned ^ ^ ^1.1 run function weapons:node/gravis/battering_ram/slam
