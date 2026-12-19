execute unless score @s weapons.node.hasta.skewer matches 1.. run return 0
execute if score @s weapons.ultimate.hasta matches 1 run return 0
execute if score @s weapons.ultimate.hasta matches 1.. run scoreboard players set @s weapons.super 0
scoreboard players set @s weapons.ultimate.hasta 1
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 1 1.4
