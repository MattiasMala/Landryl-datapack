execute if score @s weapons.t.a matches 1.. run function weapons:ability/telum/ballista/wind
tag @e[distance=..20, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, tag=!weapons.nothing] add weapons.near
tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
tag @e[tag=weapons.near] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.near
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.near, sort=nearest, limit=1] add weapons.quarry
tag @e[tag=weapons.near] remove weapons.near
execute facing entity @e[tag=weapons.quarry, limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~
execute if score @s weapons.t.b matches 1.. run scoreboard players remove @s weapons.t.b 1
execute if score @s weapons.t.b matches 1.. run return run tag @e[tag=weapons.quarry] remove weapons.quarry
execute unless entity @e[tag=weapons.quarry] run return run scoreboard players set @s weapons.t.b 5
scoreboard players set @s weapons.t.b 20
scoreboard players set @s weapons.t.a 1
item modify entity @s contents weapons:vfx/frame_1
execute as @a[tag=weapons.master, limit=1] run function weapons:ability/telum/ballista/shoot
tag @e[tag=weapons.quarry] remove weapons.quarry
