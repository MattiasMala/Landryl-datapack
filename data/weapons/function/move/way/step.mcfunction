scoreboard players set #way.step weapons.calc 0
execute positioned ^ ^ ^0.5 if block ~ ~ ~ #weapons:passable if block ~ ~1 ~ #weapons:passable if block ~0.2 ~1 ~0.2 #weapons:passable if block ~0.2 ~1 ~-0.2 #weapons:passable if block ~-0.2 ~1 ~0.2 #weapons:passable if block ~-0.2 ~1 ~-0.2 #weapons:passable run return run function weapons:move/way/ahead
execute positioned ^ ^ ^0.5 if block ~ ~ ~ #weapons:barrier run return 0
execute if block ~ ~-1 ~ #weapons:passable run return 0
execute if block ~ ~2 ~ #weapons:passable positioned ^ ^ ^0.5 positioned ~ ~1 ~ if block ~ ~ ~ #weapons:passable if block ~ ~1 ~ #weapons:passable if block ~0.2 ~1 ~0.2 #weapons:passable if block ~0.2 ~1 ~-0.2 #weapons:passable if block ~-0.2 ~1 ~0.2 #weapons:passable if block ~-0.2 ~1 ~-0.2 #weapons:passable run return run function weapons:move/way/ahead
