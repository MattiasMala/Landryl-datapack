execute if score @s weapons.a.wall_kick_done matches 1.. run return 0
execute unless score @s weapons.a.wall_kick_y > @s weapons.a.wall_kick_prev run return 0
execute rotated ~ 0 if block ^ ^1 ^0.6 #weapons:passable run return 0
function weapons:node/gladius/wall_kick/kick
