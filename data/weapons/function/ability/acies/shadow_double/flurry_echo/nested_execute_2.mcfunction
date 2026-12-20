execute at @e[tag=weapons.struck] positioned ~ ~1 ~ run function weapons:ability/acies/shadow_double/flurry_echo/nested_execute_1
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.9 1.4
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/3
