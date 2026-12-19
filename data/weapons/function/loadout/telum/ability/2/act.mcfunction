execute unless score @s weapons.node.telum.sniper_s_mark matches 1.. run return 0
execute if score @s weapons.picked matches 2102 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 2011 run return run function weapons:loadout/telum/put/1/2
execute if score @s weapons.picked matches 2012 run return run function weapons:loadout/telum/put/2/2
execute if score @s weapons.picked matches 2013 run return run function weapons:loadout/telum/put/3/2
scoreboard players set @s weapons.picked 2102
