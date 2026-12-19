execute unless score @s weapons.node.gladius.consecration matches 1.. run return 0
execute if score @s weapons.picked matches 4105 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 4011 run return run function weapons:loadout/gladius/put/1/5
execute if score @s weapons.picked matches 4012 run return run function weapons:loadout/gladius/put/2/5
execute if score @s weapons.picked matches 4013 run return run function weapons:loadout/gladius/put/3/5
scoreboard players set @s weapons.picked 4105
