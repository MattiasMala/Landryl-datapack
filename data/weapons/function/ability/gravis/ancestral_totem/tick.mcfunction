scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 40
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 unless score #slam.replay weapons.calc matches 1 run return 0
scoreboard players set #slam.n weapons.calc 3
scoreboard players set #slam.r weapons.calc 8
execute if function weapons:node/gravis/slam/claim run return 0
tag @e[distance=..8.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..4] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/gravis/ancestral_totem/tick/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
execute if score #slam.wide weapons.calc matches 1 run function weapons:ability/gravis/ancestral_totem/tick/nested_execute_2
scoreboard players set #s.factor weapons.calc 800
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute positioned ~ ~0.08 ~ run function weapons:ability/gravis/ancestral_totem/tick/nested_execute_3
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/199
playsound minecraft:entity.iron_golem.attack player @a ~ ~ ~ 0.9 0.6
function weapons:ability/range/caster
execute if score #range weapons.calc matches ..149 run function weapons:impact/hit/40
execute if score #range weapons.calc matches 150.. run function weapons:impact/hit/53
function weapons:node/gravis/slam
