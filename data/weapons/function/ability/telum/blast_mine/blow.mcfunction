execute if score @s weapons.t.age >= @s weapons.t.life run return 0
execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/begin {reach: 4000}
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..4, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:ability/telum/blast_mine/blow/nested_execute_0
scoreboard players set #s.factor weapons.calc 2000
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/311
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/312
function weapons:impact/hit/10
tag @s add weapons.node.blown
scoreboard players operation @s weapons.t.age = @s weapons.t.life
execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/done
