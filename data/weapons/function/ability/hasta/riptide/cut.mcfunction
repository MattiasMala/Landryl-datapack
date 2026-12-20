scoreboard players operation #me weapons.calc = @s weapons.pid
execute as @e[distance=..2, type=!#weapons:not_target, type=!player, tag=!weapons.thing] unless score @s weapons.a.tide_cut = #me weapons.calc run tag @s add weapons.target
tag @e[tag=weapons.target] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.target
tag @e[tag=weapons.unseen] remove weapons.unseen
particle minecraft:splash ~ ~1 ~ 0.4 0.4 0.4 0 6
execute unless entity @e[tag=weapons.target] run return 0
scoreboard players operation @e[tag=weapons.target] weapons.a.tide_cut = #me weapons.calc
scoreboard players set #s.factor weapons.calc 1200
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/263
playsound minecraft:item.trident.hit player @a ~ ~ ~ 0.6 1.2
