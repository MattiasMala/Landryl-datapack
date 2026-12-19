scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:mannequin, tag=weapons.double] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.copying
execute at @e[tag=weapons.copying, limit=1] run tag @e[distance=..3, type=!#weapons:not_target, type=!player, tag=!weapons.companion, sort=nearest, limit=1] add weapons.target
execute at @e[tag=weapons.copying, limit=1] facing entity @e[tag=weapons.target, limit=1] feet run function weapons:ability/acies/shadow_double/stab
tag @e[tag=weapons.copying] remove weapons.copying
