scoreboard players set @s weapons.picked 0
execute unless score @s weapons.node.hasta.spearfield matches 1.. run return 0
execute if score @s weapons.slot.hasta.2 matches 3 run return 0
scoreboard players set #fresh weapons.calc 1
execute if score @s weapons.slot.hasta.1 matches 3 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.hasta.1 matches 3 run scoreboard players operation @s weapons.slot.hasta.1 = @s weapons.slot.hasta.2
execute if score @s weapons.slot.hasta.3 matches 3 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.hasta.3 matches 3 run scoreboard players operation @s weapons.slot.hasta.3 = @s weapons.slot.hasta.2
scoreboard players set @s weapons.slot.hasta.2 3
execute if score #fresh weapons.calc matches 1 run scoreboard players set @s weapons.cd.hasta.spearfield 320
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
