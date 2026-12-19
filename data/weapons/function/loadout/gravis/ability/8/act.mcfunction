execute unless score @s weapons.node.gravis.ancestral_totem matches 1.. run return 0
execute if score @s weapons.picked matches 5108 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 5011 run return run function weapons:loadout/gravis/put/1/8
execute if score @s weapons.picked matches 5012 run return run function weapons:loadout/gravis/put/2/8
execute if score @s weapons.picked matches 5013 run return run function weapons:loadout/gravis/put/3/8
scoreboard players set @s weapons.picked 5108
