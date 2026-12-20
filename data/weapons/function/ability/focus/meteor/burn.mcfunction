particle minecraft:flame ~ ~0.3 ~ 2 0.2 2 0.01 4
particle minecraft:smoke ~ ~0.5 ~ 2 0.3 2 0.01 2
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 20
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
tag @e[distance=..8.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
scoreboard players set #reach weapons.calc 4000
execute if score @s weapons.a.fuel_wider matches 1.. run function weapons:node/focus/fuel/wider
function weapons:ability/range/caster
function weapons:ability/ranged/far
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
scoreboard players set #s.factor weapons.calc 400
scoreboard players set #s.push weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute at @e[tag=weapons.struck] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/105
