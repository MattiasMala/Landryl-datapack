tag @e[distance=..6.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..3.0] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:node/gravis/rubble/shatter/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
scoreboard players set #rubble.quiet weapons.calc 1
scoreboard players set #s.factor weapons.calc 500
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
scoreboard players set #main weapons.calc 1
function weapons:combat/strike
scoreboard players set #rubble.quiet weapons.calc 0
execute positioned ~ ~0.5 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/240
function weapons:impact/hit/40
