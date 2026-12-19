execute if score @s weapons.picked matches 5014 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 5501 run return run function weapons:loadout/gravis/use/1/chosen
execute if score @s weapons.picked matches 5502 run return run function weapons:loadout/gravis/use/2/chosen
execute if score @s weapons.picked matches 5503 run return run function weapons:loadout/gravis/use/3/chosen
scoreboard players set @s weapons.picked 5014
