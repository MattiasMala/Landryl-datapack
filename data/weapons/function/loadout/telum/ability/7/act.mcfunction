execute unless score @s weapons.node.telum.explosive_arrow matches 1.. run return 0
execute if score @s weapons.picked matches 2107 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 2011 run return run function weapons:loadout/telum/put/1/7
execute if score @s weapons.picked matches 2012 run return run function weapons:loadout/telum/put/2/7
execute if score @s weapons.picked matches 2013 run return run function weapons:loadout/telum/put/3/7
scoreboard players set @s weapons.picked 2107
