execute unless score @s weapons.node.gravis.cataclysm matches 1.. run return 0
execute if score @s weapons.ultimate.gravis matches 3 run return 0
execute if score @s weapons.ultimate.gravis matches 1.. run scoreboard players set @s weapons.super 0
scoreboard players set @s weapons.ultimate.gravis 3
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 1 1.4
