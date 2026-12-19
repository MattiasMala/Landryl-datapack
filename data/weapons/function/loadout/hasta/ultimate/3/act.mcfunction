execute unless score @s weapons.node.hasta.tidal_wave matches 1.. run return 0
execute if score @s weapons.picked matches 6503 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 6014 run return run function weapons:loadout/hasta/use/3/chosen
scoreboard players set @s weapons.picked 6503
