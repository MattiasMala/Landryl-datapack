scoreboard players set @s weapons.picked 0
execute unless score @s weapons.node.focus.divine_ire matches 1.. run return 0
execute if score @s weapons.slot.focus.3 matches 9 run return 0
scoreboard players set #fresh weapons.calc 1
execute if score @s weapons.slot.focus.1 matches 9 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.focus.1 matches 9 run scoreboard players operation @s weapons.slot.focus.1 = @s weapons.slot.focus.3
execute if score @s weapons.slot.focus.2 matches 9 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.focus.2 matches 9 run scoreboard players operation @s weapons.slot.focus.2 = @s weapons.slot.focus.3
scoreboard players set @s weapons.slot.focus.3 9
execute if score #fresh weapons.calc matches 1 run scoreboard players set @s weapons.cd.focus.divine_ire 240
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
