execute unless score @s weapons.node.telum.snipe matches 1.. run return 0
execute if score @s weapons.picked matches 2501 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 2014 run return run function weapons:loadout/telum/use/1/chosen
scoreboard players set @s weapons.picked 2501
