execute if score @s weapons.t.age matches ..10 run return 0
scoreboard players set #near weapons.calc 0
execute if entity @e[distance=..1.5, type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] run scoreboard players set #near weapons.calc 1
execute if entity @e[distance=..1.5, type=minecraft:armor_stand, tag=weapons.dummy] run scoreboard players set #near weapons.calc 1
execute if score #near weapons.calc matches 0 run return 0
function weapons:ability/hasta/wildfire_trap/fire
