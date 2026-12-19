execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/begin {reach: 2500}
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..2.5, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:ability/telum/blast_rain/blast/nested_execute_0
scoreboard players set #s.factor weapons.calc 600
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/320
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/105
function weapons:impact/hit/45
execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/done
