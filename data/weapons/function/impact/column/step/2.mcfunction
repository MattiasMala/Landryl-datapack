function weapons:impact/column/on
scoreboard players operation #i.stage weapons.calc = #i.chip weapons.calc
execute positioned ~ ~-2 ~ if block ~ ~ ~ #weapons:ground run function weapons:impact/chip
