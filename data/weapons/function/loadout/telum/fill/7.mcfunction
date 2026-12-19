execute if score @s weapons.slot.telum.1 matches 7 run return 0
execute if score @s weapons.slot.telum.2 matches 7 run return 0
execute if score @s weapons.slot.telum.3 matches 7 run return 0
execute unless score @s weapons.slot.telum.1 matches 1.. run return run function weapons:loadout/telum/put/1/7
execute unless score @s weapons.slot.telum.2 matches 1.. run return run function weapons:loadout/telum/put/2/7
execute unless score @s weapons.slot.telum.3 matches 1.. run return run function weapons:loadout/telum/put/3/7
