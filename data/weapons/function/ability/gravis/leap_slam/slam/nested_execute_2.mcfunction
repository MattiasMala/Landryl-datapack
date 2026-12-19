function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..4.5, type=!#weapons:not_target, type=!player, tag=!weapons.thing] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:ability/gravis/leap_slam/slam/nested_execute_1
