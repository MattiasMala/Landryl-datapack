execute as @e[distance=..2, type=!#weapons:not_target, type=!player, tag=!weapons.thing] unless score @s weapons.a.double_whirl = #me weapons.calc run tag @s add weapons.target
execute unless entity @e[tag=weapons.target] run return 0
scoreboard players operation @e[tag=weapons.target] weapons.a.double_whirl = #me weapons.calc
tag @s add weapons.copying
scoreboard players operation #owner weapons.calc = @s weapons.t.owner
execute as @a if score @s weapons.pid = #owner weapons.calc at @e[tag=weapons.copying, limit=1] run function weapons:ability/acies/shadow_double/dash_hit
tag @s remove weapons.copying
