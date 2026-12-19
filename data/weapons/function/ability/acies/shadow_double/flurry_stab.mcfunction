scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:mannequin, tag=weapons.double] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.copying
execute unless entity @e[tag=weapons.copying] run return 0
execute at @e[tag=weapons.copying, limit=1] run tag @e[distance=..3, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, sort=nearest, limit=1] add weapons.target
execute if entity @e[tag=weapons.target] as @e[tag=weapons.copying, limit=1] at @s anchored eyes run tp @s ~ ~ ~ facing entity @e[tag=weapons.target, limit=1] eyes
execute unless entity @e[tag=weapons.target] run rotate @e[tag=weapons.copying, limit=1] ~ ~
execute at @e[tag=weapons.copying, limit=1] run function weapons:ability/acies/shadow_double/flurry_jab
tag @e[tag=weapons.copying] remove weapons.copying
