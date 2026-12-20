scoreboard players operation #fuel.owner weapons.calc = @s weapons.t.owner
execute as @e[tag=weapons.flame_wall, distance=..8, sort=nearest] if score @s weapons.t.owner = #fuel.owner weapons.calc at @s run return run function weapons:node/focus/fuel/wall
