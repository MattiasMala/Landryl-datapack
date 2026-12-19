execute unless entity @a[tag=weapons.wild_master] run return 0
execute if entity @a[tag=weapons.wild_master, distance=..3] run return 0
execute if entity @a[tag=weapons.wild_master, distance=16..] at @a[tag=weapons.wild_master, limit=1] run return run function weapons:node/telum/wild_call/rejoin
execute facing entity @a[tag=weapons.wild_master, limit=1] feet rotated ~ 0 run function weapons:node/telum/wild_call/walk
