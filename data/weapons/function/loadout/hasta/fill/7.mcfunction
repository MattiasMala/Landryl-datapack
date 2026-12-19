execute if score @s weapons.slot.hasta.1 matches 7 run return 0
execute if score @s weapons.slot.hasta.2 matches 7 run return 0
execute if score @s weapons.slot.hasta.3 matches 7 run return 0
execute unless score @s weapons.slot.hasta.1 matches 1.. run return run function weapons:loadout/hasta/put/1/7
execute unless score @s weapons.slot.hasta.2 matches 1.. run return run function weapons:loadout/hasta/put/2/7
execute unless score @s weapons.slot.hasta.3 matches 1.. run return run function weapons:loadout/hasta/put/3/7
