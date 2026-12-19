execute unless score @s weapons.node.gladius.divine_storm matches 1.. run return 0
execute if score @s weapons.picked matches 4106 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 4011 run return run function weapons:loadout/gladius/put/1/6
execute if score @s weapons.picked matches 4012 run return run function weapons:loadout/gladius/put/2/6
execute if score @s weapons.picked matches 4013 run return run function weapons:loadout/gladius/put/3/6
scoreboard players set @s weapons.picked 4106
