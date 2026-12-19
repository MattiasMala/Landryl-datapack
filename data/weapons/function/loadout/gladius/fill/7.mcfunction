execute if score @s weapons.slot.gladius.1 matches 7 run return 0
execute if score @s weapons.slot.gladius.2 matches 7 run return 0
execute if score @s weapons.slot.gladius.3 matches 7 run return 0
execute unless score @s weapons.slot.gladius.1 matches 1.. run return run function weapons:loadout/gladius/put/1/7
execute unless score @s weapons.slot.gladius.2 matches 1.. run return run function weapons:loadout/gladius/put/2/7
execute unless score @s weapons.slot.gladius.3 matches 1.. run return run function weapons:loadout/gladius/put/3/7
