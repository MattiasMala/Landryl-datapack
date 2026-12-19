execute unless score @s weapons.node.gravis.bull_rush matches 1.. run return 0
execute if score @s weapons.picked matches 5104 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 5011 run return run function weapons:loadout/gravis/put/1/4
execute if score @s weapons.picked matches 5012 run return run function weapons:loadout/gravis/put/2/4
execute if score @s weapons.picked matches 5013 run return run function weapons:loadout/gravis/put/3/4
scoreboard players set @s weapons.picked 5104
