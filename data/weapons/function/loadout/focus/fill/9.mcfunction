execute if score @s weapons.slot.focus.1 matches 9 run return 0
execute if score @s weapons.slot.focus.2 matches 9 run return 0
execute if score @s weapons.slot.focus.3 matches 9 run return 0
execute unless score @s weapons.slot.focus.1 matches 1.. run return run function weapons:loadout/focus/put/1/9
execute unless score @s weapons.slot.focus.2 matches 1.. run return run function weapons:loadout/focus/put/2/9
execute unless score @s weapons.slot.focus.3 matches 1.. run return run function weapons:loadout/focus/put/3/9
