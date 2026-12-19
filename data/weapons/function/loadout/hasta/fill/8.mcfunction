execute if score @s weapons.slot.hasta.1 matches 8 run return 0
execute if score @s weapons.slot.hasta.2 matches 8 run return 0
execute if score @s weapons.slot.hasta.3 matches 8 run return 0
execute unless score @s weapons.slot.hasta.1 matches 1.. run return run function weapons:loadout/hasta/put/1/8
execute unless score @s weapons.slot.hasta.2 matches 1.. run return run function weapons:loadout/hasta/put/2/8
execute unless score @s weapons.slot.hasta.3 matches 1.. run return run function weapons:loadout/hasta/put/3/8
