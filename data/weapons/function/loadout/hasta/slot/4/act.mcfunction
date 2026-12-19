execute if score @s weapons.picked matches 6014 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 6501 run return run function weapons:loadout/hasta/use/1/chosen
execute if score @s weapons.picked matches 6502 run return run function weapons:loadout/hasta/use/2/chosen
execute if score @s weapons.picked matches 6503 run return run function weapons:loadout/hasta/use/3/chosen
scoreboard players set @s weapons.picked 6014
