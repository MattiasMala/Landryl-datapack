execute if score @s weapons.slot.hasta.1 matches 3 run return 0
execute if score @s weapons.slot.hasta.2 matches 3 run return 0
execute if score @s weapons.slot.hasta.3 matches 3 run return 0
execute unless score @s weapons.slot.hasta.1 matches 1.. run return run function weapons:loadout/hasta/put/1/3
execute unless score @s weapons.slot.hasta.2 matches 1.. run return run function weapons:loadout/hasta/put/2/3
execute unless score @s weapons.slot.hasta.3 matches 1.. run return run function weapons:loadout/hasta/put/3/3
