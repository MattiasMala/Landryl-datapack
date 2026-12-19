scoreboard players set @s weapons.picked 0
execute unless score @s weapons.node.gravis.ancestral_totem matches 1.. run return 0
execute if score @s weapons.slot.gravis.3 matches 8 run return 0
scoreboard players set #fresh weapons.calc 1
execute if score @s weapons.slot.gravis.1 matches 8 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.gravis.1 matches 8 run scoreboard players operation @s weapons.slot.gravis.1 = @s weapons.slot.gravis.3
execute if score @s weapons.slot.gravis.2 matches 8 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.gravis.2 matches 8 run scoreboard players operation @s weapons.slot.gravis.2 = @s weapons.slot.gravis.3
scoreboard players set @s weapons.slot.gravis.3 8
execute if score #fresh weapons.calc matches 1 run scoreboard players set @s weapons.cd.gravis.ancestral_totem 180
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
