execute if score @s weapons.slot.gravis.1 matches 5 run return 0
execute if score @s weapons.slot.gravis.2 matches 5 run return 0
execute if score @s weapons.slot.gravis.3 matches 5 run return 0
execute unless score @s weapons.slot.gravis.1 matches 1.. run return run function weapons:loadout/gravis/put/1/5
execute unless score @s weapons.slot.gravis.2 matches 1.. run return run function weapons:loadout/gravis/put/2/5
execute unless score @s weapons.slot.gravis.3 matches 1.. run return run function weapons:loadout/gravis/put/3/5
