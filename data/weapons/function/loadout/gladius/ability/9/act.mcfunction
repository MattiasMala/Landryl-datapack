execute unless score @s weapons.node.gladius.rising_cut matches 1.. run return 0
execute if score @s weapons.picked matches 4109 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 4011 run return run function weapons:loadout/gladius/put/1/9
execute if score @s weapons.picked matches 4012 run return run function weapons:loadout/gladius/put/2/9
execute if score @s weapons.picked matches 4013 run return run function weapons:loadout/gladius/put/3/9
scoreboard players set @s weapons.picked 4109
