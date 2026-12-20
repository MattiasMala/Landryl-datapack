scoreboard players set @s weapons.a.challenge 120
tag @e[distance=..20.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..10] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/gravis/challenge/shout/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.dared
tag @e[tag=weapons.ranged] remove weapons.ranged
tag @e[type=minecraft:armor_stand, tag=weapons.dared, tag=!weapons.dummy] remove weapons.dared
scoreboard players set @e[tag=weapons.dared] weapons.a.challenged 120
scoreboard players operation @e[tag=weapons.dared] weapons.a.challenged.by = @s weapons.pid
tag @e[tag=weapons.dared] add weapons.marked
tag @s add weapons.daring
execute as @e[tag=weapons.dared] at @s run function weapons:ability/gravis/challenge/shout/nested_execute_1
tag @s remove weapons.daring
tag @e[tag=weapons.dared] remove weapons.dared
function weapons:ability/gravis/challenge/count
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/190
playsound minecraft:event.raid.horn player @a ~ ~ ~ 2 1.3
function weapons:impact/hit/31
