scoreboard players set #s.factor weapons.calc 300
scoreboard players operation #s.factor weapons.calc *= @s weapons.t.a
scoreboard players add #s.factor weapons.calc 1600
execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/begin {reach: 3000}
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..3, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:ability/telum/explosive_arrow/blow/nested_execute_0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/67
execute positioned ~ ~-0.8 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/68
function weapons:impact/hit/10
execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/done
