scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:mannequin, tag=weapons.double] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.copying
execute unless entity @e[tag=weapons.copying] run return 0
execute at @e[tag=weapons.copying, limit=1] run tag @e[distance=..3, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, sort=nearest, limit=1] add weapons.target
scoreboard players set #s.factor weapons.calc 500
scoreboard players operation #s.factor weapons.calc *= #flurry.n weapons.calc
scoreboard players set #t weapons.calc 400
scoreboard players operation #s.factor weapons.calc *= #t weapons.calc
scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
scoreboard players set @s weapons.a.double_acting 1
execute at @e[tag=weapons.copying, limit=1] run function weapons:combat/strike
scoreboard players set @s weapons.a.double_acting 0
execute at @e[tag=weapons.copying, limit=1] run function weapons:ability/acies/shadow_double/flurry_echo/nested_execute_1
tag @e[tag=weapons.copying] remove weapons.copying
