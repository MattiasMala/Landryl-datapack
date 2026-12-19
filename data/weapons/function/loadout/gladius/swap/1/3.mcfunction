scoreboard players set @s weapons.picked 0
scoreboard players add @s weapons.slot.gladius.1 0
scoreboard players add @s weapons.slot.gladius.3 0
scoreboard players operation @s weapons.slot.gladius.1 >< @s weapons.slot.gladius.3
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
