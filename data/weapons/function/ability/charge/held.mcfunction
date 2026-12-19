execute unless score @s weapons.sneak_t matches 1..20 run return run function weapons:ability/charge/over
function weapons:ability/charge/weapon
execute if score @s weapons.charging matches 1 run return run function weapons:ability/charge/step/blood
execute if score @s weapons.charging matches 2 run return run function weapons:ability/charge/step/gold
execute if score @s weapons.charging matches 3 run return run function weapons:ability/charge/step/shadow
execute if score @s weapons.charging matches 4 run return run function weapons:ability/charge/step/fire
execute if score @s weapons.charging matches 5 run return run function weapons:ability/charge/step/arcane
execute if score @s weapons.charging matches 6 run return run function weapons:ability/charge/step/wind
execute if score @s weapons.charging matches 7 run return run function weapons:ability/charge/step/frost
execute if score @s weapons.charging matches 8 run return run function weapons:ability/charge/step/earth
execute if score @s weapons.charging matches 9 run return run function weapons:ability/charge/step/nature
execute if score @s weapons.charging matches 10 run return run function weapons:ability/charge/step/water
