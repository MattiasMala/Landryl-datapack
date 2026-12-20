tag @e[distance=..4, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, tag=!weapons.clapped] add weapons.near
tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
tag @e[tag=weapons.near] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.near
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.near, sort=nearest, limit=1] add weapons.arc_end
tag @e[tag=weapons.near] remove weapons.near
execute unless entity @e[tag=weapons.arc_end] run return 0
scoreboard players set #arc weapons.calc 48
execute facing entity @e[tag=weapons.arc_end, limit=1] feet positioned ~ ~1 ~ run function weapons:ability/arc/earth
tag @e[tag=weapons.arc_end] add weapons.jumped
tag @e[tag=weapons.arc_end] add weapons.clapped
tag @e[tag=weapons.arc_end] remove weapons.arc_end
