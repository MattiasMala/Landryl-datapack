execute if score @s weapons.a.image_wait matches 1.. run scoreboard players remove @s weapons.a.image_wait 1
tag @e[distance=..8, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, tag=!weapons.nothing] add weapons.near
tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
tag @e[tag=weapons.near] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.near
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.near, sort=nearest, limit=1] add weapons.prey
tag @e[tag=weapons.near] remove weapons.near
execute unless entity @e[tag=weapons.prey] run return run function weapons:ability/acies/shadow_double/heel
execute if entity @e[tag=weapons.prey, distance=..3] run function weapons:ability/acies/shadow_double/jab
execute unless entity @e[tag=weapons.prey, distance=..3] facing entity @e[tag=weapons.prey, limit=1] feet rotated ~ 0 run function weapons:ability/acies/shadow_double/walk
tag @e[tag=weapons.prey] remove weapons.prey
