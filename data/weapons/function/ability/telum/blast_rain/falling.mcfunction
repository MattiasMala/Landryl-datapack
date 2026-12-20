function weapons:ability/telum/blast_rain/ground
execute at @e[type=minecraft:marker, tag=weapons.rain_point, limit=1] run function weapons:ability/telum/blast_rain/arrow
kill @e[type=minecraft:marker, tag=weapons.rain_point]
