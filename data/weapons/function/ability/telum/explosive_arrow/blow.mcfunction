scoreboard players set #s.factor weapons.calc 300
scoreboard players operation #s.factor weapons.calc *= @s weapons.t.a
scoreboard players add #s.factor weapons.calc 1600
execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/begin {reach: 3000}
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
tag @e[distance=..6.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..3] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/telum/explosive_arrow/blow/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/67
execute positioned ~ ~-0.8 ~ run function weapons:ability/telum/explosive_arrow/blow/nested_execute_1
function weapons:ability/range/caster
execute if score #range weapons.calc matches ..83 run function weapons:impact/hit/10
execute if score #range weapons.calc matches 84..116 run function weapons:impact/hit/11
execute if score #range weapons.calc matches 117..149 run function weapons:impact/hit/12
execute if score #range weapons.calc matches 150..183 run function weapons:impact/hit/13
execute if score #range weapons.calc matches 184.. run function weapons:impact/hit/14
execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/done
