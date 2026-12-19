execute if score @s weapons.slot.telum.1 matches 5 run return 0
execute if score @s weapons.slot.telum.2 matches 5 run return 0
execute if score @s weapons.slot.telum.3 matches 5 run return 0
execute unless score @s weapons.slot.telum.1 matches 1.. run return run function weapons:loadout/telum/put/1/5
execute unless score @s weapons.slot.telum.2 matches 1.. run return run function weapons:loadout/telum/put/2/5
execute unless score @s weapons.slot.telum.3 matches 1.. run return run function weapons:loadout/telum/put/3/5
