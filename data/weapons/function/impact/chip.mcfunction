execute if score #i.stage weapons.calc matches ..-1 run scoreboard players set #i.stage weapons.calc 0
execute positioned ~ ~0.5 ~ as @e[type=minecraft:item_display, tag=weapons.chip, distance=..0.9, limit=1] run return run function weapons:impact/chip/again
execute if block ~ ~1 ~ #weapons:passable positioned ~ ~1 ~ summon minecraft:item_display run return run function weapons:impact/chip/over
execute if block ~ ~ ~-1 #weapons:passable positioned ~ ~0.5 ~-0.75 rotated 0 0 summon minecraft:item_display run return run function weapons:impact/chip/beside
execute if block ~ ~ ~1 #weapons:passable positioned ~ ~0.5 ~0.75 rotated 180 0 summon minecraft:item_display run return run function weapons:impact/chip/beside
execute if block ~-1 ~ ~ #weapons:passable positioned ~-0.75 ~0.5 ~ rotated -90 0 summon minecraft:item_display run return run function weapons:impact/chip/beside
execute if block ~1 ~ ~ #weapons:passable positioned ~0.75 ~0.5 ~ rotated 90 0 summon minecraft:item_display run return run function weapons:impact/chip/beside
