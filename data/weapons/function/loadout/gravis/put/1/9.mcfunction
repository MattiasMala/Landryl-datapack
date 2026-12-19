scoreboard players set @s weapons.picked 0
execute unless score @s weapons.node.gravis.thunderclap matches 1.. run return 0
execute if score @s weapons.slot.gravis.1 matches 9 run return 0
scoreboard players set #fresh weapons.calc 1
execute if score @s weapons.slot.gravis.2 matches 9 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.gravis.2 matches 9 run scoreboard players operation @s weapons.slot.gravis.2 = @s weapons.slot.gravis.1
execute if score @s weapons.slot.gravis.3 matches 9 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.gravis.3 matches 9 run scoreboard players operation @s weapons.slot.gravis.3 = @s weapons.slot.gravis.1
scoreboard players set @s weapons.slot.gravis.1 9
execute if score #fresh weapons.calc matches 1 run scoreboard players set @s weapons.cd.gravis.thunderclap 240
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
