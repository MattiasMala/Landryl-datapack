scoreboard players set @s weapons.picked 0
scoreboard players add @s weapons.slot.hasta.2 0
scoreboard players add @s weapons.slot.hasta.3 0
scoreboard players operation @s weapons.slot.hasta.2 >< @s weapons.slot.hasta.3
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
