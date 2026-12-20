scoreboard players operation #wf.by weapons.calc = @s weapons.a.burning.by
scoreboard players set #wf weapons.calc 0
execute as @a if score @s weapons.pid = #wf.by weapons.calc if score @s weapons.node.focus.wildfire matches 1.. if score @s weapons.attack matches 1 run scoreboard players set #wf weapons.calc 1
execute unless score #wf weapons.calc matches 1 run return 0
tag @e[distance=..2, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.kindling
tag @e[type=minecraft:armor_stand, tag=weapons.kindling, tag=!weapons.dummy] remove weapons.kindling
execute as @e[tag=weapons.kindling] if score @s weapons.a.burning matches 1.. run tag @s remove weapons.kindling
tag @e[tag=weapons.kindling] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.kindling
tag @e[tag=weapons.unseen] remove weapons.unseen
execute as @e[tag=weapons.kindling] at @s run function weapons:node/focus/wildfire/catch
tag @e[tag=weapons.kindling] remove weapons.kindling
