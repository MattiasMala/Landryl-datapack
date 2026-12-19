execute unless score @s weapons.node.focus.arcane_missiles matches 1.. run return 0
execute if score @s weapons.picked matches 1104 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 1011 run return run function weapons:loadout/focus/put/1/4
execute if score @s weapons.picked matches 1012 run return run function weapons:loadout/focus/put/2/4
execute if score @s weapons.picked matches 1013 run return run function weapons:loadout/focus/put/3/4
scoreboard players set @s weapons.picked 1104
