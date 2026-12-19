execute if score @s weapons.slot.hasta.1 matches 4 run return 0
execute if score @s weapons.slot.hasta.2 matches 4 run return 0
execute if score @s weapons.slot.hasta.3 matches 4 run return 0
execute unless score @s weapons.slot.hasta.1 matches 1.. run return run function weapons:loadout/hasta/put/1/4
execute unless score @s weapons.slot.hasta.2 matches 1.. run return run function weapons:loadout/hasta/put/2/4
execute unless score @s weapons.slot.hasta.3 matches 1.. run return run function weapons:loadout/hasta/put/3/4
