execute if score @s weapons.attack matches 1 run return run function weapons:loadout/focus/open
execute if score @s weapons.attack matches 2 run return run function weapons:loadout/telum/open
execute if score @s weapons.attack matches 3 run return run function weapons:loadout/acies/open
execute if score @s weapons.attack matches 4 run return run function weapons:loadout/gladius/open
execute if score @s weapons.attack matches 5 run return run function weapons:loadout/gravis/open
execute if score @s weapons.attack matches 6 run return run function weapons:loadout/hasta/open
tellraw @s {text: "Hold a weapon of the pack to choose its abilities.", color: "red"}
