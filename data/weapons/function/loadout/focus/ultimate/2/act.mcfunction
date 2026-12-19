execute unless score @s weapons.node.focus.arcane_surge matches 1.. run return 0
execute if score @s weapons.picked matches 1502 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 1014 run return run function weapons:loadout/focus/use/2/chosen
scoreboard players set @s weapons.picked 1502
