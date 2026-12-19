execute if score @s weapons.slot.gladius.1 matches 4 run return 0
execute if score @s weapons.slot.gladius.2 matches 4 run return 0
execute if score @s weapons.slot.gladius.3 matches 4 run return 0
execute unless score @s weapons.slot.gladius.1 matches 1.. run return run function weapons:loadout/gladius/put/1/4
execute unless score @s weapons.slot.gladius.2 matches 1.. run return run function weapons:loadout/gladius/put/2/4
execute unless score @s weapons.slot.gladius.3 matches 1.. run return run function weapons:loadout/gladius/put/3/4
