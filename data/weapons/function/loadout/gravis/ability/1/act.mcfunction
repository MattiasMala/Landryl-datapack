execute unless score @s weapons.node.gravis.leap_slam matches 1.. run return 0
execute if score @s weapons.picked matches 5101 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 5011 run return run function weapons:loadout/gravis/put/1/1
execute if score @s weapons.picked matches 5012 run return run function weapons:loadout/gravis/put/2/1
execute if score @s weapons.picked matches 5013 run return run function weapons:loadout/gravis/put/3/1
scoreboard players set @s weapons.picked 5101
