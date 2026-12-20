execute if score @s weapons.t.age >= @s weapons.t.life run return 0
execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/begin {reach: 4000}
tag @e[distance=..8.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..4] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/telum/blast_mine/blow/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
scoreboard players set #s.factor weapons.calc 2000
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/317
execute positioned ~ ~0.08 ~ run function weapons:ability/telum/blast_mine/blow/nested_execute_1
function weapons:ability/range/caster
execute if score #range weapons.calc matches ..83 run function weapons:impact/hit/10
execute if score #range weapons.calc matches 84..116 run function weapons:impact/hit/11
execute if score #range weapons.calc matches 117..149 run function weapons:impact/hit/12
execute if score #range weapons.calc matches 150..183 run function weapons:impact/hit/13
execute if score #range weapons.calc matches 184.. run function weapons:impact/hit/14
tag @s add weapons.node.blown
scoreboard players operation @s weapons.t.age = @s weapons.t.life
execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/done
