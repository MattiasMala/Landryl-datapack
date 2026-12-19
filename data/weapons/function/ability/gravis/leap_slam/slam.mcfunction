scoreboard players set #slam.n weapons.calc 1
scoreboard players set #slam.r weapons.calc 6
execute if function weapons:node/gravis/slam/claim run return 0
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..3, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:ability/gravis/leap_slam/slam/nested_execute_0
execute if score #slam.wide weapons.calc matches 1 run function weapons:ability/gravis/leap_slam/slam/nested_execute_2
function weapons:node/gravis/tremor/widen
scoreboard players set #s.factor weapons.calc 1500
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
function weapons:combat/strike
execute positioned ~ ~0.08 ~ run function weapons:ability/gravis/leap_slam/slam/nested_execute_3
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/7
function weapons:impact/hit/27
function weapons:node/gravis/slam
