function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..8, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:node/gravis/tremor/wide/5/nested_execute_0
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/174
