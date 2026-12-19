fill ~-1 ~-1 ~-1 ~1 ~1 ~1 air replace minecraft:fire
fill ~-1 ~-1 ~-1 ~1 ~1 ~1 air replace minecraft:soul_fire
execute as @e[type=#minecraft:impact_projectiles, distance=..1.5] facing entity @s feet rotated ~ 0 positioned as @s run function weapons:node/gladius/deflecting_wind/aside
