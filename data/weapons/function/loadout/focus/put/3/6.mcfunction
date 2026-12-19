scoreboard players set @s weapons.picked 0
execute unless score @s weapons.node.focus.arcane_orb matches 1.. run return 0
execute if score @s weapons.slot.focus.3 matches 6 run return 0
scoreboard players set #fresh weapons.calc 1
execute if score @s weapons.slot.focus.1 matches 6 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.focus.1 matches 6 run scoreboard players operation @s weapons.slot.focus.1 = @s weapons.slot.focus.3
execute if score @s weapons.slot.focus.2 matches 6 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.focus.2 matches 6 run scoreboard players operation @s weapons.slot.focus.2 = @s weapons.slot.focus.3
scoreboard players set @s weapons.slot.focus.3 6
execute if score #fresh weapons.calc matches 1 run scoreboard players set @s weapons.cd.focus.arcane_orb 240
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
