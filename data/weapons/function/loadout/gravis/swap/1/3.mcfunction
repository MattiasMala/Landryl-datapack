scoreboard players set @s weapons.picked 0
scoreboard players add @s weapons.slot.gravis.1 0
scoreboard players add @s weapons.slot.gravis.3 0
scoreboard players operation @s weapons.slot.gravis.1 >< @s weapons.slot.gravis.3
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
