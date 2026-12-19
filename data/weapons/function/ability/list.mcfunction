execute unless score @s weapons.attack matches 1.. run return run tellraw @s {text: "Hold a weapon to see the abilities of its category.", color: "red"}
execute if score @s weapons.attack matches 1 run return run function weapons:ability/focus
execute if score @s weapons.attack matches 2 run return run function weapons:ability/telum
execute if score @s weapons.attack matches 3 run return run function weapons:ability/acies
execute if score @s weapons.attack matches 4 run return run function weapons:ability/gladius
execute if score @s weapons.attack matches 5 run return run function weapons:ability/gravis
execute if score @s weapons.attack matches 6 run return run function weapons:ability/hasta
