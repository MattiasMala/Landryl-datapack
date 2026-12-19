execute if score @s weapons.slot.gladius.1 matches 5 run return 0
execute if score @s weapons.slot.gladius.2 matches 5 run return 0
execute if score @s weapons.slot.gladius.3 matches 5 run return 0
execute unless score @s weapons.slot.gladius.1 matches 1.. run return run function weapons:loadout/gladius/put/1/5
execute unless score @s weapons.slot.gladius.2 matches 1.. run return run function weapons:loadout/gladius/put/2/5
execute unless score @s weapons.slot.gladius.3 matches 1.. run return run function weapons:loadout/gladius/put/3/5
