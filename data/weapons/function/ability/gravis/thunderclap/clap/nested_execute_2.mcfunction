function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..9.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:ability/gravis/thunderclap/clap/nested_execute_1
