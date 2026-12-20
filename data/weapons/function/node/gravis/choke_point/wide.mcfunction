tag @e[distance=..3.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing] add weapons.target
tag @e[tag=weapons.target] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.target
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.struck, tag=weapons.target] remove weapons.target
execute rotated ~ 0 positioned ^ ^ ^1000 run tag @e[tag=weapons.target, distance=1000..] remove weapons.target
execute unless entity @e[tag=weapons.target] run return 0
scoreboard players set #main weapons.calc 1
function weapons:combat/strike
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/230
