tag @e[distance=..6.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..3] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:node/acies/bloodburst/burst/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/54
function weapons:impact/hit/2
execute unless entity @e[tag=weapons.target] run return 0
scoreboard players operation #s.add weapons.calc = @s weapons.t.a
scoreboard players set #s.factor weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
