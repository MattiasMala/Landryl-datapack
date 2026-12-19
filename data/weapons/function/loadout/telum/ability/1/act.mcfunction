execute unless score @s weapons.node.telum.piercing_shot matches 1.. run return 0
execute if score @s weapons.picked matches 2101 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 2011 run return run function weapons:loadout/telum/put/1/1
execute if score @s weapons.picked matches 2012 run return run function weapons:loadout/telum/put/2/1
execute if score @s weapons.picked matches 2013 run return run function weapons:loadout/telum/put/3/1
scoreboard players set @s weapons.picked 2101
