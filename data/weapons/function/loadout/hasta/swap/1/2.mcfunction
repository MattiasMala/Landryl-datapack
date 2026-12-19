scoreboard players set @s weapons.picked 0
scoreboard players add @s weapons.slot.hasta.1 0
scoreboard players add @s weapons.slot.hasta.2 0
scoreboard players operation @s weapons.slot.hasta.1 >< @s weapons.slot.hasta.2
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
