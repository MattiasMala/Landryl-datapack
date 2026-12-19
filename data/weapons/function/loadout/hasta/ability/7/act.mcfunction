execute unless score @s weapons.node.hasta.riptide matches 1.. run return 0
execute if score @s weapons.picked matches 6107 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 6011 run return run function weapons:loadout/hasta/put/1/7
execute if score @s weapons.picked matches 6012 run return run function weapons:loadout/hasta/put/2/7
execute if score @s weapons.picked matches 6013 run return run function weapons:loadout/hasta/put/3/7
scoreboard players set @s weapons.picked 6107
