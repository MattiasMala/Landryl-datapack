tag @e[tag=weapons.target, sort=nearest, limit=1] add weapons.prey
execute as @e[type=minecraft:wolf, tag=weapons.wolf] if score @s weapons.t.owner = #p.owner weapons.calc run function weapons:ability/telum/call_wolf/send
tag @e[tag=weapons.prey] remove weapons.prey
