scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:mannequin, tag=weapons.double] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.mirroring
execute unless entity @e[tag=weapons.mirroring] run return 0
execute at @e[tag=weapons.mirroring, limit=1] run function weapons:ability/acies/shadow_double/repeat/nested_execute_0
execute if entity @e[tag=weapons.mirror] as @e[tag=weapons.mirroring, limit=1] at @s anchored eyes run tp @s ~ ~ ~ facing entity @e[tag=weapons.mirror, limit=1] eyes
execute unless entity @e[tag=weapons.mirror] run rotate @e[tag=weapons.mirroring, limit=1] ~ ~
tag @e[tag=weapons.mirroring] add weapons.copying
function weapons:ability/acies/shadow_double/rhythm
tag @e[tag=weapons.mirroring] remove weapons.copying
scoreboard players set @s weapons.a.double_acting 1
execute if score #cast.number weapons.calc matches 1 run function weapons:ability/acies/shadow_double/repeat/puncture
execute if score #cast.number weapons.calc matches 2 run function weapons:ability/acies/shadow_double/repeat/whirling_blades
execute if score #cast.number weapons.calc matches 3 run function weapons:ability/acies/shadow_double/repeat/eviscerate
execute if score #cast.number weapons.calc matches 5 run function weapons:ability/acies/shadow_double/repeat/riposte
execute if score #cast.number weapons.calc matches 6 run function weapons:ability/acies/shadow_double/repeat/fan_of_knives
execute if score #cast.number weapons.calc matches 7 run function weapons:ability/acies/shadow_double/repeat/shadowstep
execute if score #cast.number weapons.calc matches 9 run function weapons:ability/acies/shadow_double/repeat/umbral_blades
execute if score #cast.number weapons.calc matches 10 run function weapons:ability/acies/shadow_double/repeat/death_sentence
execute if score #cast.number weapons.calc matches 11 run function weapons:ability/acies/shadow_double/repeat/killing_spree
execute if score #cast.number weapons.calc matches 12 run function weapons:ability/acies/shadow_double/repeat/nightfall
scoreboard players set @s weapons.a.double_acting 0
tag @e[tag=weapons.mirror] remove weapons.mirror
tag @e[tag=weapons.mirroring] remove weapons.mirroring
