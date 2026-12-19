scoreboard players set @s weapons.picked 0
execute unless score @s weapons.node.telum.piercing_shot matches 1.. run return 0
execute if score @s weapons.slot.telum.1 matches 1 run return 0
scoreboard players set #fresh weapons.calc 1
execute if score @s weapons.slot.telum.2 matches 1 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.telum.2 matches 1 run scoreboard players operation @s weapons.slot.telum.2 = @s weapons.slot.telum.1
execute if score @s weapons.slot.telum.3 matches 1 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.telum.3 matches 1 run scoreboard players operation @s weapons.slot.telum.3 = @s weapons.slot.telum.1
scoreboard players set @s weapons.slot.telum.1 1
execute if score #fresh weapons.calc matches 1 run scoreboard players set @s weapons.cd.telum.piercing_shot 160
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
