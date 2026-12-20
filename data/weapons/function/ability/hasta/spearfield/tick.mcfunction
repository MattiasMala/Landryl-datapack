tag @e[distance=..4.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..2] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/hasta/spearfield/tick/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.afield
tag @e[tag=weapons.ranged] remove weapons.ranged
execute as @e[tag=weapons.afield] run function weapons:ability/hasta/spearfield/walk
tag @e[tag=weapons.afield] remove weapons.afield
tag @e[tag=weapons.target] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.target
tag @e[tag=weapons.unseen] remove weapons.unseen
execute unless entity @e[tag=weapons.target] run return 0
scoreboard players set #s.factor weapons.calc 500
scoreboard players set #s.push weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute at @e[tag=weapons.struck] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/248
playsound minecraft:item.trident.hit player @a ~ ~ ~ 0.5 1.4
function weapons:node/hasta/tripwire/sprung
