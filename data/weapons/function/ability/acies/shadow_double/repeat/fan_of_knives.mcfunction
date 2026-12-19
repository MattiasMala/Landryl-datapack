execute if entity @e[tag=weapons.mirror] at @e[tag=weapons.mirroring, limit=1] facing entity @e[tag=weapons.mirror, limit=1] feet rotated ~ 0 run return run function weapons:ability/acies/shadow_double/repeat/fan_throw
execute at @e[tag=weapons.mirroring, limit=1] rotated ~ 0 run function weapons:ability/acies/shadow_double/repeat/fan_throw
