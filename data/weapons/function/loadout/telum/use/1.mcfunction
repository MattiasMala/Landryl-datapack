execute unless score @s weapons.node.telum.snipe matches 1.. run return 0
execute if score @s weapons.ultimate.telum matches 1 run return 0
execute if score @s weapons.ultimate.telum matches 1.. run scoreboard players set @s weapons.super 0
scoreboard players set @s weapons.ultimate.telum 1
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 1 1.4
