execute unless entity @e[tag=weapons.wild_prey, distance=..2.5] facing entity @e[tag=weapons.wild_prey, limit=1] feet rotated ~ 0 run function weapons:node/telum/wild_call/walk
execute if entity @e[tag=weapons.wild_prey, distance=..2.5] if score @s weapons.a.wild_bite matches ..0 run function weapons:node/telum/wild_call/bite
