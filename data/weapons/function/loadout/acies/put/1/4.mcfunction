scoreboard players set @s weapons.picked 0
execute unless score @s weapons.node.acies.blade_flurry matches 1.. run return 0
execute if score @s weapons.slot.acies.1 matches 4 run return 0
scoreboard players set #fresh weapons.calc 1
execute if score @s weapons.slot.acies.2 matches 4 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.acies.2 matches 4 run scoreboard players operation @s weapons.slot.acies.2 = @s weapons.slot.acies.1
execute if score @s weapons.slot.acies.3 matches 4 run scoreboard players set #fresh weapons.calc 0
execute if score @s weapons.slot.acies.3 matches 4 run scoreboard players operation @s weapons.slot.acies.3 = @s weapons.slot.acies.1
scoreboard players set @s weapons.slot.acies.1 4
execute if score #fresh weapons.calc matches 1 run scoreboard players set @s weapons.cd.acies.blade_flurry 160
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1 1.2
