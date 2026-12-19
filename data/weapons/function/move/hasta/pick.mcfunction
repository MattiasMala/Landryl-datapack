scoreboard players add @s weapons.combo 1
function weapons:move/hasta/fourth
execute if score #m.level weapons.calc matches 1.. run return run function weapons:move/start/hasta_long
execute if score @s weapons.node.hasta.three_prongs matches 1.. if score @s weapons.node.hasta.scythe_arc matches 1.. if score @s weapons.ultimate.hasta matches 3 run return run function weapons:move/start/hasta_prongs
execute if score @s weapons.node.hasta.scythe_arc matches 1.. run return run function weapons:move/hasta/arc_side
execute if score @s weapons.node.hasta.three_prongs matches 1.. run return run function weapons:move/start/hasta_prongs
scoreboard players operation #n weapons.calc = @s weapons.combo
scoreboard players set #t weapons.calc 2
scoreboard players operation #n weapons.calc %= #t weapons.calc
execute if score #n weapons.calc matches 0 run return run function weapons:move/start/hasta_thrust_high
return run function weapons:move/start/hasta_thrust
