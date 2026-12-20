execute unless score @s weapons.node.acies.lurker matches 1.. run return 0
execute unless score @s weapons.attack matches 3 run return 0
execute unless predicate weapons:node/acies/lurker_dark run return 0
tag @e[distance=..48, type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] add weapons.lurked_now
tag @e[tag=weapons.lurked_now] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.lurked_now
tag @e[tag=weapons.unseen] remove weapons.unseen
