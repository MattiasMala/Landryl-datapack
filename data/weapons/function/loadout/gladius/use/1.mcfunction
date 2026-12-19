execute unless score @s weapons.node.gladius.bladestorm matches 1.. run return 0
execute if score @s weapons.ultimate.gladius matches 1 run return 0
execute if score @s weapons.ultimate.gladius matches 1.. run scoreboard players set @s weapons.super 0
scoreboard players set @s weapons.ultimate.gladius 1
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 1 1.4
