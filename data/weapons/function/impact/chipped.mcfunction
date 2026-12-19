execute if score @s weapons.heave >= @s weapons.heave.end run return run kill @s
execute if entity @s[tag=!weapons.chip_beside] at @s unless block ~ ~-0.5 ~ #weapons:ground run return run kill @s
execute if entity @s[tag=weapons.chip_beside] at @s unless block ^ ^ ^0.75 #weapons:ground run kill @s
