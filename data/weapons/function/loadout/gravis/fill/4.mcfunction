execute if score @s weapons.slot.gravis.1 matches 4 run return 0
execute if score @s weapons.slot.gravis.2 matches 4 run return 0
execute if score @s weapons.slot.gravis.3 matches 4 run return 0
execute unless score @s weapons.slot.gravis.1 matches 1.. run return run function weapons:loadout/gravis/put/1/4
execute unless score @s weapons.slot.gravis.2 matches 1.. run return run function weapons:loadout/gravis/put/2/4
execute unless score @s weapons.slot.gravis.3 matches 1.. run return run function weapons:loadout/gravis/put/3/4
