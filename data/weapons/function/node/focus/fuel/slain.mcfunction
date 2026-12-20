execute as @e[tag=weapons.thing, distance=..16.0] if score @s weapons.t.kind matches 16 run function weapons:node/focus/fuel/feed
execute as @e[tag=weapons.wall_flame, distance=..1.2, sort=nearest, limit=1] at @s run function weapons:node/focus/fuel/flame
