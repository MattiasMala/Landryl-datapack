execute if entity @e[tag=weapons.mirror] at @e[tag=weapons.mirroring, limit=1] facing entity @e[tag=weapons.mirror, limit=1] feet run return run function weapons:ability/acies/shadow_double/repeat/eviscerate_hit
execute at @e[tag=weapons.mirroring, limit=1] run function weapons:ability/acies/shadow_double/repeat/eviscerate_hit
