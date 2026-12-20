scoreboard players set #slam.n weapons.calc 1
scoreboard players set #slam.r weapons.calc 6
execute if function weapons:node/gravis/slam/claim run return 0
tag @e[distance=..6.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..3] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/gravis/leap_slam/slam/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
execute if score #slam.wide weapons.calc matches 1 run function weapons:ability/gravis/leap_slam/slam/nested_execute_2
function weapons:node/gravis/tremor/widen
scoreboard players set #s.factor weapons.calc 1500
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
function weapons:combat/strike
execute positioned ~ ~0.08 ~ run function weapons:ability/gravis/leap_slam/slam/nested_execute_3
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/7
function weapons:ability/range/caster
execute if score #range weapons.calc matches ..83 run function weapons:impact/hit/43
execute if score #range weapons.calc matches 84..116 run function weapons:impact/hit/44
execute if score #range weapons.calc matches 117..149 run function weapons:impact/hit/45
execute if score #range weapons.calc matches 150..183 run function weapons:impact/hit/46
execute if score #range weapons.calc matches 184.. run function weapons:impact/hit/47
function weapons:node/gravis/slam
