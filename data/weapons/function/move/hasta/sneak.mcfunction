execute if score @s weapons.node.hasta.trident_throw matches 1.. if score @s weapons.node.hasta.low_sweep matches 1.. if score @s weapons.ultimate.hasta matches 3 run return run function weapons:move/start/hasta_throw
execute if score @s weapons.node.hasta.low_sweep matches 1.. run return run function weapons:move/hasta/low_start
execute if score @s weapons.node.hasta.trident_throw matches 1.. run return run function weapons:move/start/hasta_throw
return 0
