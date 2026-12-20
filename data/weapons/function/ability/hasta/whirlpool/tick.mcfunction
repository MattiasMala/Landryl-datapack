function weapons:node/hasta/quench/pool
execute if score @s weapons.t.age matches 1 run function weapons:node/hasta/soaked/pool
particle minecraft:splash ~ ~0.3 ~ 1.4 0.1 1.4 0 4
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 2
scoreboard players operation #t weapons.calc %= #n weapons.calc
scoreboard players set #efficiency weapons.calc 100
execute as @a[tag=weapons.master, limit=1] run function weapons:ability/efficiency
execute if score #t weapons.calc matches 0 run function weapons:ability/hasta/whirlpool/drag
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 20
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
tag @e[distance=..5.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..2.5] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/hasta/whirlpool/tick/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
scoreboard players set #s.factor weapons.calc 500
scoreboard players set #s.push weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/267
playsound minecraft:entity.player.splash player @a ~ ~ ~ 0.5 0.8
