execute if block ~ ~ ~ #weapons:ground run return run function weapons:impact/chips
execute unless block ~ ~ ~ #weapons:passable run return 0
execute if block ~ ~-1 ~ #weapons:ground run return run function weapons:impact/raise
execute unless block ~ ~-1 ~ #weapons:passable run return 0
execute positioned ~ ~-1 ~ if block ~ ~-1 ~ #weapons:ground run return run function weapons:impact/raise
execute positioned ~ ~-1 ~ unless block ~ ~-1 ~ #weapons:passable run return 0
execute positioned ~ ~-2 ~ if block ~ ~-1 ~ #weapons:ground run function weapons:impact/raise
