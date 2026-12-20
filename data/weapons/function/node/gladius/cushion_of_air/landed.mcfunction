scoreboard players operation #fall weapons.calc = @s weapons.a.cushion_of_air_peak
scoreboard players operation #fall weapons.calc -= @s weapons.a.cushion_of_air_y
execute unless score #fall weapons.calc matches 5.. run return 0
tag @e[distance=..8.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..4] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:node/gladius/cushion_of_air/landed/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.gusted
tag @e[tag=weapons.ranged] remove weapons.ranged
tag @e[type=minecraft:armor_stand, tag=weapons.gusted, tag=!weapons.dummy] remove weapons.gusted
execute as @e[tag=weapons.gusted] facing entity @s feet rotated ~ 0 positioned as @s run function weapons:node/gladius/cushion_of_air/landed/nested_execute_1
tag @e[tag=weapons.gusted] remove weapons.gusted
execute positioned ~ ~0.1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/170
playsound minecraft:entity.breeze.slide player @a ~ ~ ~ 0.7 0.9
function weapons:impact/hit/26
