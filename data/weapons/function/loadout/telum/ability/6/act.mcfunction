execute unless score @s weapons.node.telum.kill_command matches 1.. run return 0
execute if score @s weapons.picked matches 2106 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 2011 run return run function weapons:loadout/telum/put/1/6
execute if score @s weapons.picked matches 2012 run return run function weapons:loadout/telum/put/2/6
execute if score @s weapons.picked matches 2013 run return run function weapons:loadout/telum/put/3/6
scoreboard players set @s weapons.picked 2106
