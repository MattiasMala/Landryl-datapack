tag @s add weapons.crashing
execute as @e[distance=..1.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.crashing] unless score @s weapons.a.collateral.flung matches 1.. run tag @s add weapons.target
tag @e[type=minecraft:armor_stand, tag=weapons.target, tag=!weapons.dummy] remove weapons.target
tag @e[tag=weapons.target] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.target
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @s remove weapons.crashing
execute if entity @e[tag=weapons.target] run return run function weapons:node/gravis/collateral/into_enemy
scoreboard players set #walled weapons.calc 0
execute facing entity @a[tag=weapons.thrower, limit=1] feet rotated ~ 0 positioned ^ ^0.5 ^-0.9 unless predicate weapons:free run scoreboard players set #walled weapons.calc 1
execute if score #walled weapons.calc matches 1 run function weapons:node/gravis/collateral/into_wall
