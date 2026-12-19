execute unless score @s weapons.node.gladius.avenging_wrath matches 1.. run return 0
execute if score @s weapons.picked matches 4502 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 4014 run return run function weapons:loadout/gladius/use/2/chosen
scoreboard players set @s weapons.picked 4502
