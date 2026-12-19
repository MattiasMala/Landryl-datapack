function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..3, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:node/hasta/corpse_explosion/burst/nested_execute_0
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/47
function weapons:impact/hit/7
execute unless entity @e[tag=weapons.target] run return 0
scoreboard players set #s.factor weapons.calc 1200
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
