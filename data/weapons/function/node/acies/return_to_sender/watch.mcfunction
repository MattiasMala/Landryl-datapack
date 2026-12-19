tag @e[type=#minecraft:impact_projectiles, distance=..6, tag=!weapons.return_to_sender] add weapons.return_to_sender.near
execute as @e[tag=weapons.return_to_sender.near] if function weapons:node/acies/return_to_sender/friendly run tag @s remove weapons.return_to_sender.near
execute rotated ~ 0 positioned ^ ^ ^1000 as @e[tag=weapons.return_to_sender.near, distance=..1000] run tag @s add weapons.return_to_sender.back
tag @s add weapons.return_to_sender.me
execute as @e[tag=weapons.return_to_sender.back] at @s run function weapons:node/acies/return_to_sender/back
tag @s remove weapons.return_to_sender.me
tag @e[tag=weapons.return_to_sender.near] remove weapons.return_to_sender.near
tag @e[tag=weapons.return_to_sender.back] remove weapons.return_to_sender.back
