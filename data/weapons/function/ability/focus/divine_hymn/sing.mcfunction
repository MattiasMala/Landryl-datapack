scoreboard players set @s weapons.busy 2
particle minecraft:note ~ ~2.2 ~ 0.6 0.3 0.6 1 1
scoreboard players operation #t weapons.calc = @s weapons.channel_t
scoreboard players set #n weapons.calc 20
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 1 run return 0
function weapons:node/focus/luminary/giving
function weapons:ability/efficiency
scoreboard players set #delta weapons.calc 120
function weapons:ability/efficiency/delta
function weapons:health/heal
function weapons:ability/efficiency
tag @s add weapons.self
tag @a[distance=..20.0, gamemode=!spectator, tag=!weapons.self] add weapons.in_reach
tag @e[distance=..20.0, tag=weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..10] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/focus/divine_hymn/sing/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.ally
tag @e[tag=weapons.ranged] remove weapons.ranged
tag @e[tag=weapons.ally] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/thin/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/thin/check
tag @e[tag=weapons.unseen] remove weapons.ally
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @s remove weapons.self
tag @s remove weapons.ally
execute as @e[tag=weapons.ally] at @s run function weapons:ability/focus/divine_hymn/sing/nested_execute_1
tag @e[tag=weapons.ally] remove weapons.ally
function weapons:node/focus/luminary/given
function weapons:node/focus/lantern/light
tag @e[distance=..20.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..10] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/focus/divine_hymn/sing/nested_execute_2
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
scoreboard players set #s.factor weapons.calc 800
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute positioned ~ ~0.08 ~ run function weapons:ability/focus/divine_hymn/sing/nested_execute_3
execute at @e[tag=weapons.struck] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/110
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/34
playsound minecraft:block.beacon.ambient player @a ~ ~ ~ 1 1.6
playsound minecraft:block.note_block.chime player @a ~ ~ ~ 0.8 1.2
