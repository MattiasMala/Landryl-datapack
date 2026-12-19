scoreboard players set #drop weapons.calc 12
execute as @e[type=minecraft:marker, tag=weapons.point, limit=1] at @s run function weapons:ability/look/drop
