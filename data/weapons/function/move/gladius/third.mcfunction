execute if score @s weapons.node.gladius.flowing_blade matches 1.. if score @s weapons.node.gladius.third_stroke matches 1.. if score @s weapons.ultimate.gladius matches 3 run return run function weapons:move/start/gladius_spin
execute if score @s weapons.node.gladius.third_stroke matches 1.. run return run function weapons:move/start/gladius_thrust
execute if score @s weapons.node.gladius.flowing_blade matches 1.. run return run function weapons:move/start/gladius_spin
return 0
