execute unless score #landed weapons.calc matches 1 run return 0
tag @e[tag=weapons.target, sort=nearest, limit=1] add weapons.prey
tag @e[tag=weapons.target] add weapons.volley_hit
tag @e[tag=weapons.target] remove weapons.target
execute as @a[tag=weapons.owner, limit=1] run function weapons:ability/telum/kill_command/volley
function weapons:combat/projectile/load
tag @e[tag=weapons.volley_hit] add weapons.target
tag @e[tag=weapons.volley_hit] remove weapons.volley_hit
tag @e[tag=weapons.prey] remove weapons.prey
