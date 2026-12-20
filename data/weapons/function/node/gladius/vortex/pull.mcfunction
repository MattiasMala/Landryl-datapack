tag @e[distance=..14.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..7] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:node/gladius/vortex/pull/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.vortex
tag @e[tag=weapons.ranged] remove weapons.ranged
tag @e[type=minecraft:armor_stand, tag=weapons.vortex, tag=!weapons.dummy] remove weapons.vortex
execute as @e[tag=weapons.vortex] run function weapons:node/gladius/vortex/pull/nested_execute_1
tag @e[tag=weapons.vortex] remove weapons.vortex
execute positioned ~ ~0.1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/164
playsound minecraft:item.trident.riptide_1 player @a ~ ~ ~ 0.7 0.8
