tag @e[distance=..10.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..5] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/focus/meteor/crash/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
scoreboard players set #s.factor weapons.calc 5000
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/100
execute positioned ~ ~0.08 ~ run function weapons:ability/focus/meteor/crash/nested_execute_1
function weapons:ability/range/caster
execute if score #range weapons.calc matches ..54 run function weapons:impact/hit/20
execute if score #range weapons.calc matches 55..64 run function weapons:impact/hit/21
execute if score #range weapons.calc matches 65..74 run function weapons:impact/hit/22
execute if score #range weapons.calc matches 75..83 run function weapons:impact/hit/23
execute if score #range weapons.calc matches 84 run function weapons:impact/hit/24
execute if score #range weapons.calc matches 85..94 run function weapons:impact/hit/25
execute if score #range weapons.calc matches 95..104 run function weapons:impact/hit/26
execute if score #range weapons.calc matches 105..114 run function weapons:impact/hit/27
execute if score #range weapons.calc matches 115..116 run function weapons:impact/hit/28
execute if score #range weapons.calc matches 117..149 run function weapons:impact/hit/29
execute if score #range weapons.calc matches 150..183 run function weapons:impact/hit/30
execute if score #range weapons.calc matches 184.. run function weapons:impact/hit/31
execute as @a[tag=weapons.master, limit=1] run function weapons:ability/focus/meteor/crater
function weapons:node/focus/steam/meteor
