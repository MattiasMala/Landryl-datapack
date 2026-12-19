execute unless score @s weapons.attack matches 1.. run return 0
execute if score @s weapons.last_category = @s weapons.attack run return 0
execute if score @s weapons.last_category matches 1.. if score @s weapons.attack matches 1 run function weapons:loadout/focus/restart
execute if score @s weapons.last_category matches 1.. if score @s weapons.attack matches 2 run function weapons:loadout/telum/restart
execute if score @s weapons.last_category matches 1.. if score @s weapons.attack matches 3 run function weapons:loadout/acies/restart
execute if score @s weapons.last_category matches 1.. if score @s weapons.attack matches 4 run function weapons:loadout/gladius/restart
execute if score @s weapons.last_category matches 1.. if score @s weapons.attack matches 5 run function weapons:loadout/gravis/restart
execute if score @s weapons.last_category matches 1.. if score @s weapons.attack matches 6 run function weapons:loadout/hasta/restart
scoreboard players operation @s weapons.last_category = @s weapons.attack
