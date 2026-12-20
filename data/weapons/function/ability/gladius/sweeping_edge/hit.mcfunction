tag @e[distance=..8.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..4] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/gladius/sweeping_edge/hit/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
scoreboard players set #s.factor weapons.calc 1500
scoreboard players set #s.push weapons.calc 2
scoreboard players set #s.away weapons.calc 1
function weapons:combat/strike
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/125
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/126
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 1 0.7
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/4
execute if score @s weapons.node.gladius.collision matches 1.. run function weapons:node/gladius/collision/swept
