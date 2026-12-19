scoreboard players set @s weapons.picked 0
execute unless score @s weapons.node.hasta.wildfire_trap matches 1.. run return 0
execute if score @s weapons.slot.hasta.1 matches 2 run return 0
scoreboard players set #fresh weapons.calc 1
execute if score @s weapons.slot.hasta.2 matches 2 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.hasta.2 matches 2 run scoreboard players operation @s weapons.slot.hasta.2 = @s weapons.slot.hasta.1
execute if score @s weapons.slot.hasta.3 matches 2 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.hasta.3 matches 2 run scoreboard players operation @s weapons.slot.hasta.3 = @s weapons.slot.hasta.1
scoreboard players set @s weapons.slot.hasta.1 2
execute if score #fresh weapons.calc matches 1 run scoreboard players set @s weapons.cd.hasta.wildfire_trap 240
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
