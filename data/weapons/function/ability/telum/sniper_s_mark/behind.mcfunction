tag @e[distance=..5, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, tag=!weapons.target] add weapons.near
tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
execute at @e[tag=weapons.sniped, limit=1] run function weapons:ability/telum/sniper_s_mark/behind/nested_execute_0
tag @e[tag=weapons.near, sort=nearest, limit=3] add weapons.split
tag @e[tag=weapons.near] remove weapons.near
execute unless entity @e[tag=weapons.split] run return 0
scoreboard players set #s.factor weapons.calc 600
function weapons:move/scale
execute at @e[tag=weapons.sniped, limit=1] as @e[tag=weapons.split] run function weapons:ability/telum/sniper_s_mark/fork
tag @e[tag=weapons.split] remove weapons.split
