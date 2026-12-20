execute unless entity @e[tag=weapons.mirror] run return 0
scoreboard players set #boost weapons.calc 1500
function weapons:ability/efficiency/boost
execute as @e[tag=weapons.mirroring, limit=1] at @s run function weapons:ability/acies/shadow_double/repeat/step
