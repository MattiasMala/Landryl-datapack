scoreboard players set @s weapons.picked 0
scoreboard players add @s weapons.slot.acies.1 0
scoreboard players add @s weapons.slot.acies.2 0
scoreboard players operation @s weapons.slot.acies.1 >< @s weapons.slot.acies.2
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
