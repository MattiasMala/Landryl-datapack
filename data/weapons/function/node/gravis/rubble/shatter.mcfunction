function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..3.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:node/gravis/rubble/shatter/nested_execute_0
scoreboard players set #rubble.quiet weapons.calc 1
scoreboard players set #s.factor weapons.calc 500
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
function weapons:combat/strike
scoreboard players set #rubble.quiet weapons.calc 0
execute positioned ~ ~0.5 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/234
function weapons:impact/hit/24
