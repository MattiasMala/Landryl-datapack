execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @s[dx=0, dy=0, dz=0] run return 1
scoreboard players remove #sight weapons.calc 1
execute if score #sight weapons.calc matches ..0 run return 0
execute positioned ^ ^ ^0.5 unless predicate weapons:free unless block ~ ~ ~ #weapons:refracting run return 0
execute positioned ^ ^ ^0.5 run return run function weapons:terrain/sight/weapons/refracting/step
