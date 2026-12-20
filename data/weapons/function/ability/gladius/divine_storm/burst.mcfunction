tag @e[distance=..10.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..5] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/gladius/divine_storm/burst/nested_execute_0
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
function weapons:combat/strike
function weapons:ability/efficiency
tag @s add weapons.self
tag @a[distance=..10.0, gamemode=!spectator, tag=!weapons.self] add weapons.in_reach
tag @e[distance=..10.0, tag=weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..5] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/gladius/divine_storm/burst/nested_execute_1
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.ally
tag @e[tag=weapons.ranged] remove weapons.ranged
tag @e[tag=weapons.ally] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/thin/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/thin/check
tag @e[tag=weapons.unseen] remove weapons.ally
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @s remove weapons.self
execute as @e[tag=weapons.ally] at @s run function weapons:ability/gladius/divine_storm/burst/nested_execute_2
tag @e[tag=weapons.ally] remove weapons.ally
execute positioned ~ ~0.1 ~ run function weapons:ability/gladius/divine_storm/burst/nested_execute_3
execute at @e[tag=weapons.struck] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/138
playsound minecraft:entity.lightning_bolt.thunder player @a ~ ~ ~ 0.5 1.8
function weapons:impact/hit/18
