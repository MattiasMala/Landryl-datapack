scoreboard players set @s weapons.picked 0
execute unless score @s weapons.node.gladius.sweeping_edge matches 1.. run return 0
execute if score @s weapons.slot.gladius.3 matches 2 run return 0
scoreboard players set #fresh weapons.calc 1
execute if score @s weapons.slot.gladius.1 matches 2 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.gladius.1 matches 2 run scoreboard players operation @s weapons.slot.gladius.1 = @s weapons.slot.gladius.3
execute if score @s weapons.slot.gladius.2 matches 2 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.gladius.2 matches 2 run scoreboard players operation @s weapons.slot.gladius.2 = @s weapons.slot.gladius.3
scoreboard players set @s weapons.slot.gladius.3 2
execute if score #fresh weapons.calc matches 1 run scoreboard players set @s weapons.cd.gladius.sweeping_edge 240
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
