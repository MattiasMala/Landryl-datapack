execute unless score @s weapons.node.gravis.bloodthirst matches 1.. run return 0
execute if score @s weapons.picked matches 5102 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 5011 run return run function weapons:loadout/gravis/put/1/2
execute if score @s weapons.picked matches 5012 run return run function weapons:loadout/gravis/put/2/2
execute if score @s weapons.picked matches 5013 run return run function weapons:loadout/gravis/put/3/2
scoreboard players set @s weapons.picked 5102
