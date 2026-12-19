execute unless score @s weapons.node.focus.meteor matches 1.. run return 0
execute if score @s weapons.picked matches 1501 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 1014 run return run function weapons:loadout/focus/use/1/chosen
scoreboard players set @s weapons.picked 1501
