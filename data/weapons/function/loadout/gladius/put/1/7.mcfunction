scoreboard players set @s weapons.picked 0
execute unless score @s weapons.node.gladius.wind_slash matches 1.. run return 0
execute if score @s weapons.slot.gladius.1 matches 7 run return 0
scoreboard players set #fresh weapons.calc 1
execute if score @s weapons.slot.gladius.2 matches 7 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.gladius.2 matches 7 run scoreboard players operation @s weapons.slot.gladius.2 = @s weapons.slot.gladius.1
execute if score @s weapons.slot.gladius.3 matches 7 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.gladius.3 matches 7 run scoreboard players operation @s weapons.slot.gladius.3 = @s weapons.slot.gladius.1
scoreboard players set @s weapons.slot.gladius.1 7
execute if score #fresh weapons.calc matches 1 run scoreboard players set @s weapons.cd.gladius.wind_slash 120
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
