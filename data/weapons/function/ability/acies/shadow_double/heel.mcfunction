execute if entity @a[tag=weapons.master, distance=..3] run return 0
execute if entity @a[tag=weapons.master, distance=16..] at @a[tag=weapons.master, limit=1] run return run function weapons:ability/acies/shadow_double/rejoin
execute facing entity @a[tag=weapons.master, limit=1] feet rotated ~ 0 run function weapons:ability/acies/shadow_double/walk
