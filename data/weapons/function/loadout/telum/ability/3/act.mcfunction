execute unless score @s weapons.node.telum.barrage matches 1.. run return 0
execute if score @s weapons.picked matches 2103 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 2011 run return run function weapons:loadout/telum/put/1/3
execute if score @s weapons.picked matches 2012 run return run function weapons:loadout/telum/put/2/3
execute if score @s weapons.picked matches 2013 run return run function weapons:loadout/telum/put/3/3
scoreboard players set @s weapons.picked 2103
