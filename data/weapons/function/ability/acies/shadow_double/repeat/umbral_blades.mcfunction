scoreboard players set #t.life weapons.calc 120
function weapons:ability/duration/life
scoreboard players set #n weapons.calc 10
scoreboard players operation #t.life weapons.calc /= #n weapons.calc
execute if score #t.life weapons.calc matches ..0 run scoreboard players set #t.life weapons.calc 1
scoreboard players operation #t.life weapons.calc *= #n weapons.calc
execute as @e[tag=weapons.mirroring, limit=1] at @s run function weapons:ability/acies/shadow_double/repeat/umbral_raise
