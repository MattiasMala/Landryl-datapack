scoreboard players set #slam.n weapons.calc 5
scoreboard players set #slam.r weapons.calc 12
execute if function weapons:node/gravis/slam/claim run return 0
tag @e[distance=..12.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..6] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/gravis/thunderclap/clap/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
execute if score #slam.wide weapons.calc matches 1 run function weapons:ability/gravis/thunderclap/clap/nested_execute_2
scoreboard players set #s.factor weapons.calc 1800
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
tag @e[tag=weapons.struck] add weapons.clapped
execute at @e[tag=weapons.clapped] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/201
execute as @e[tag=weapons.clapped] at @s run function weapons:ability/gravis/thunderclap/jump
tag @e[tag=weapons.jumped] add weapons.target
scoreboard players set #s.factor weapons.calc 1800
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute at @e[tag=weapons.jumped] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/202
function weapons:node/gravis/slam
tag @e[tag=weapons.clapped] remove weapons.clapped
tag @e[tag=weapons.jumped] remove weapons.jumped
execute rotated 0 0 positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/203
execute rotated 45 0 positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/203
execute rotated 90 0 positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/203
execute rotated 135 0 positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/203
execute rotated 180 0 positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/203
execute rotated 225 0 positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/203
execute rotated 270 0 positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/203
execute rotated 315 0 positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/203
function weapons:ability/range/caster
execute if score #range weapons.calc matches ..74 run function weapons:impact/hit/54
execute if score #range weapons.calc matches 75..124 run function weapons:impact/hit/55
execute if score #range weapons.calc matches 125..174 run function weapons:impact/hit/56
execute if score #range weapons.calc matches 175.. run function weapons:impact/hit/57
