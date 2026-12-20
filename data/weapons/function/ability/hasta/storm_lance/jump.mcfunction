execute if score #jumps weapons.calc matches ..0 run return 0
scoreboard players remove #jumps weapons.calc 1
tag @e[distance=..5, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, tag=!weapons.shocked] add weapons.near
tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
tag @e[tag=weapons.near] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.near
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.near, sort=nearest, limit=1] add weapons.arc_end
tag @e[tag=weapons.near] remove weapons.near
execute unless entity @e[tag=weapons.arc_end] run return 0
scoreboard players set #s.factor weapons.calc 800
function weapons:move/scale
scoreboard players set #arc weapons.calc 48
execute facing entity @e[tag=weapons.arc_end, limit=1] feet positioned ~ ~1 ~ run function weapons:ability/arc/water
execute rotated ~ 0 as @e[tag=weapons.arc_end, limit=1] positioned as @s run function weapons:combat/hit
execute at @e[tag=weapons.arc_end, limit=1] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/270
tag @e[tag=weapons.arc_end] add weapons.shocked
tag @e[tag=weapons.arc_end] add weapons.lance_on
tag @e[tag=weapons.arc_end] remove weapons.arc_end
execute at @e[tag=weapons.lance_on, limit=1] run function weapons:ability/hasta/storm_lance/hop
