execute unless score @s weapons.node.gladius.wind_slash matches 1.. run return 0
execute if score @s weapons.picked matches 4107 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 4011 run return run function weapons:loadout/gladius/put/1/7
execute if score @s weapons.picked matches 4012 run return run function weapons:loadout/gladius/put/2/7
execute if score @s weapons.picked matches 4013 run return run function weapons:loadout/gladius/put/3/7
scoreboard players set @s weapons.picked 4107
