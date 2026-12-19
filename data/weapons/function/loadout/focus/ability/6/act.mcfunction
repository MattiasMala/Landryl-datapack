execute unless score @s weapons.node.focus.arcane_orb matches 1.. run return 0
execute if score @s weapons.picked matches 1106 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 1011 run return run function weapons:loadout/focus/put/1/6
execute if score @s weapons.picked matches 1012 run return run function weapons:loadout/focus/put/2/6
execute if score @s weapons.picked matches 1013 run return run function weapons:loadout/focus/put/3/6
scoreboard players set @s weapons.picked 1106
