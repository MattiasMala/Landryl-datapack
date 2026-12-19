execute if score @s weapons.a.image_wait matches 1.. run return 0
tag @s add weapons.copying
tag @e[tag=weapons.prey, limit=1] add weapons.target
execute as @a[tag=weapons.master, limit=1] at @e[tag=weapons.copying, limit=1] facing entity @e[tag=weapons.prey, limit=1] feet run function weapons:ability/acies/shadow_double/stab
tag @s remove weapons.copying
