execute unless score @s weapons.node.gladius.hundred_cuts matches 1.. run return 0
execute if score @s weapons.picked matches 4503 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 4014 run return run function weapons:loadout/gladius/use/3/chosen
scoreboard players set @s weapons.picked 4503
