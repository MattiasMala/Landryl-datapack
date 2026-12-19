execute unless score @s weapons.node.gladius.mortal_strike matches 1.. run return 0
execute if score @s weapons.picked matches 4101 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 4011 run return run function weapons:loadout/gladius/put/1/1
execute if score @s weapons.picked matches 4012 run return run function weapons:loadout/gladius/put/2/1
execute if score @s weapons.picked matches 4013 run return run function weapons:loadout/gladius/put/3/1
scoreboard players set @s weapons.picked 4101
