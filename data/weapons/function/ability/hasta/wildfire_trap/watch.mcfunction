execute if score @s weapons.t.age matches ..10 run return 0
tag @e[distance=..1.5, type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] add weapons.near
tag @e[distance=..1.5, type=minecraft:armor_stand, tag=weapons.dummy] add weapons.near
tag @e[tag=weapons.near] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.near
tag @e[tag=weapons.unseen] remove weapons.unseen
scoreboard players set #near weapons.calc 0
execute if entity @e[tag=weapons.near] run scoreboard players set #near weapons.calc 1
tag @e[tag=weapons.near] remove weapons.near
execute if score #near weapons.calc matches 0 run return 0
function weapons:ability/hasta/wildfire_trap/fire
