execute if score @s weapons.busy matches 1.. run return 0
execute if score @s weapons.attack matches 1 unless score @s weapons.move matches 130 run return run function weapons:ability/charge/raise/focus
execute if score @s weapons.attack matches 2 unless score @s weapons.move matches 111 run return run function weapons:ability/charge/raise/telum
execute if score @s weapons.attack matches 3 unless score @s weapons.move matches 20 run return run function weapons:ability/charge/raise/acies
execute if score @s weapons.attack matches 4 unless score @s weapons.move matches 43 run return run function weapons:ability/charge/raise/gladius
execute if score @s weapons.attack matches 5 unless score @s weapons.move matches 67 run return run function weapons:ability/charge/raise/gravis
execute if score @s weapons.attack matches 6 unless score @s weapons.move matches 92 run return run function weapons:ability/charge/raise/hasta
