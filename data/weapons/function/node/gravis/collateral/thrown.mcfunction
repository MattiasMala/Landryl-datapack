execute unless score @s weapons.node.gravis.collateral matches 1.. run return 0
execute unless score @s weapons.attack matches 5 run return 0
scoreboard players set @e[tag=weapons.cowed] weapons.a.collateral.flung 8
scoreboard players operation @e[tag=weapons.cowed] weapons.a.collateral.flung.by = @s weapons.pid
tag @e[tag=weapons.cowed] add weapons.marked
