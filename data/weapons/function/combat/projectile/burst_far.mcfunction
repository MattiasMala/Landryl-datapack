scoreboard players operation #reach weapons.calc = #p.burst weapons.calc
scoreboard players operation #reach weapons.calc *= #p.reach weapons.calc
execute store result storage weapons:tmp bursting.far double 0.01 run scoreboard players get #reach weapons.calc
execute if entity @e[tag=weapons.target] at @e[tag=weapons.target, sort=nearest, limit=1] run return run function weapons:combat/projectile/burst_tag with storage weapons:tmp bursting
function weapons:combat/projectile/burst_tag with storage weapons:tmp bursting
