execute unless score @s weapons.node.hasta.spearfield matches 1.. run return 0
execute if score @s weapons.picked matches 6103 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 6011 run return run function weapons:loadout/hasta/put/1/3
execute if score @s weapons.picked matches 6012 run return run function weapons:loadout/hasta/put/2/3
execute if score @s weapons.picked matches 6013 run return run function weapons:loadout/hasta/put/3/3
scoreboard players set @s weapons.picked 6103
