execute unless score @s weapons.node.focus.flame_wall matches 1.. run return 0
execute if score @s weapons.picked matches 1102 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 1011 run return run function weapons:loadout/focus/put/1/2
execute if score @s weapons.picked matches 1012 run return run function weapons:loadout/focus/put/2/2
execute if score @s weapons.picked matches 1013 run return run function weapons:loadout/focus/put/3/2
scoreboard players set @s weapons.picked 1102
