execute unless score @s weapons.node.gravis.unbreakable matches 1.. run return 0
execute if score @s weapons.ultimate.gravis matches 2 run return 0
execute if score @s weapons.ultimate.gravis matches 1.. run scoreboard players set @s weapons.super 0
scoreboard players set @s weapons.ultimate.gravis 2
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 1 1.4
