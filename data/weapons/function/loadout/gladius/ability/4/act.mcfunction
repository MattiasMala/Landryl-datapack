execute unless score @s weapons.node.gladius.judgment matches 1.. run return 0
execute if score @s weapons.picked matches 4104 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 4011 run return run function weapons:loadout/gladius/put/1/4
execute if score @s weapons.picked matches 4012 run return run function weapons:loadout/gladius/put/2/4
execute if score @s weapons.picked matches 4013 run return run function weapons:loadout/gladius/put/3/4
scoreboard players set @s weapons.picked 4104
