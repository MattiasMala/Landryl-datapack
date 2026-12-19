execute unless score @s weapons.node.telum.stampede matches 1.. run return 0
execute if score @s weapons.picked matches 2502 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 2014 run return run function weapons:loadout/telum/use/2/chosen
scoreboard players set @s weapons.picked 2502
