execute store result storage weapons:tmp health_args.amount float 0.01 run scoreboard players get #diff weapons.calc
function weapons:health/damage with storage weapons:tmp health_args
scoreboard players operation @s weapons.health_seen = #target weapons.calc
