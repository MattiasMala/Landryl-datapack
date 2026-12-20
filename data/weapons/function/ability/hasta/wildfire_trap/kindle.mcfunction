tag @e[distance=..8.0, type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..4] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/hasta/wildfire_trap/kindle/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.igniting
tag @e[tag=weapons.ranged] remove weapons.ranged
execute as @e[tag=weapons.igniting] run data modify entity @s Fire set value 40s
tag @e[tag=weapons.igniting] remove weapons.igniting
