execute if score @s weapons.picked matches 1014 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 1501 run return run function weapons:loadout/focus/use/1/chosen
execute if score @s weapons.picked matches 1502 run return run function weapons:loadout/focus/use/2/chosen
execute if score @s weapons.picked matches 1503 run return run function weapons:loadout/focus/use/3/chosen
scoreboard players set @s weapons.picked 1014
