execute unless score @s weapons.node.focus.divine_hymn matches 1.. run return 0
execute if score @s weapons.picked matches 1503 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 1014 run return run function weapons:loadout/focus/use/3/chosen
scoreboard players set @s weapons.picked 1503
