tp @s ~ ~ ~ facing entity @e[tag=weapons.sought, limit=1] eyes
tag @s add weapons.aiming
execute as @e[tag=weapons.sought, limit=1] at @s positioned ~-0.5 ~1 ~-0.5 if entity @s[dx=0, dy=0, dz=0] at @s anchored eyes positioned ^ ^ ^ positioned ~ ~-0.45 ~ facing entity @e[tag=weapons.aiming, limit=1] feet facing ^ ^ ^-1 positioned as @e[tag=weapons.aiming, limit=1] run tp @e[tag=weapons.aiming, limit=1] ~ ~ ~ ~ ~
tag @s remove weapons.aiming
