tag @e[distance=..16, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, tag=!weapons.nothing] add weapons.near
tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
tag @e[tag=weapons.near, sort=nearest, limit=1] add weapons.sought
tag @e[tag=weapons.near] remove weapons.near
