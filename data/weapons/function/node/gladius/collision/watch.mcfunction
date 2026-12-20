scoreboard players operation #by weapons.calc = @s weapons.a.collision_watch.by
execute as @a if score @s weapons.pid = #by weapons.calc if score @s weapons.node.gladius.collision matches 1.. if score @s weapons.attack matches 4 run tag @s add weapons.pusher
execute unless entity @a[tag=weapons.pusher] run return 0
scoreboard players set #crashed weapons.calc 0
execute facing entity @a[tag=weapons.pusher, limit=1] feet rotated ~ 0 positioned ^ ^0.5 ^-1 unless block ~ ~ ~ #weapons:passable run scoreboard players set #crashed weapons.calc 1
tag @s add weapons.bumping
tag @e[distance=..1, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, tag=!weapons.bumping] add weapons.near
tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
tag @e[tag=weapons.near] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.near
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.near, sort=nearest, limit=1] add weapons.bumped
tag @e[tag=weapons.near] remove weapons.near
tag @s remove weapons.bumping
execute if entity @e[tag=weapons.bumped] run scoreboard players set #crashed weapons.calc 1
execute unless score #crashed weapons.calc matches 1 run return run tag @a[tag=weapons.pusher] remove weapons.pusher
tag @s add weapons.target
tag @e[tag=weapons.bumped] add weapons.target
tag @e[tag=weapons.bumped] remove weapons.bumped
scoreboard players set @s weapons.a.collision_watch 1
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/131
function weapons:impact/hit/40
execute if score @s weapons.a.collision_main matches 1 run scoreboard players set #main weapons.calc 1
execute as @a[tag=weapons.pusher, limit=1] run function weapons:node/gladius/collision/watch/nested_execute_0
tag @a[tag=weapons.pusher] remove weapons.pusher
