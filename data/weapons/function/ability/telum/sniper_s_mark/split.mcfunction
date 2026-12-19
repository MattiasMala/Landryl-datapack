execute as @e[tag=weapons.target] if score @s weapons.a.sniped matches 1.. if score @s weapons.a.sniped.by = #p.owner weapons.calc run tag @s add weapons.sniped
execute unless entity @e[tag=weapons.sniped] run return 0
execute at @e[tag=weapons.sniped, limit=1] rotated as @s rotated ~ 0 positioned ^ ^ ^4 run function weapons:ability/telum/sniper_s_mark/behind
tag @e[tag=weapons.sniped] remove weapons.sniped
