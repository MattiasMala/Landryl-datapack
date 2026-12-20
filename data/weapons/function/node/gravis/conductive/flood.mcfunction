tag @e[distance=..24.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..12] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:node/gravis/conductive/flood/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.conducted
tag @e[tag=weapons.ranged] remove weapons.ranged
execute as @e[tag=weapons.conducted] at @s unless block ~ ~ ~ minecraft:water run tag @s remove weapons.conducted
tag @e[tag=weapons.clapped, tag=weapons.conducted] remove weapons.conducted
execute unless entity @e[tag=weapons.conducted] run return 0
tag @e[tag=weapons.conducted] add weapons.target
scoreboard players operation #s.factor weapons.calc = #slam.f weapons.calc
function weapons:combat/strike
execute at @e[tag=weapons.conducted] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/201
tag @e[tag=weapons.conducted] add weapons.clapped
tag @e[tag=weapons.conducted] remove weapons.conducted
