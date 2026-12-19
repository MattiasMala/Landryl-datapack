execute if score @s weapons.slot.gladius.1 matches 1 run return 0
execute if score @s weapons.slot.gladius.2 matches 1 run return 0
execute if score @s weapons.slot.gladius.3 matches 1 run return 0
execute unless score @s weapons.slot.gladius.1 matches 1.. run return run function weapons:loadout/gladius/put/1/1
execute unless score @s weapons.slot.gladius.2 matches 1.. run return run function weapons:loadout/gladius/put/2/1
execute unless score @s weapons.slot.gladius.3 matches 1.. run return run function weapons:loadout/gladius/put/3/1
