scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 4
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 1 run return 0
scoreboard players operation #blast weapons.calc = @s weapons.t.age
scoreboard players operation #blast weapons.calc /= #n weapons.calc
scoreboard players operation #coming weapons.calc = #blast weapons.calc
scoreboard players add #coming weapons.calc 2
scoreboard players set #n weapons.calc 20
scoreboard players operation #blast weapons.calc %= #n weapons.calc
scoreboard players operation #coming weapons.calc %= #n weapons.calc
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players add #t weapons.calc 8
execute if score #t weapons.calc > @s weapons.t.life run scoreboard players set #coming weapons.calc -1
execute if score #blast weapons.calc matches 0 positioned ~0.95 ~ ~ run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 0 positioned ~0.95 ~ ~ run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 1 positioned ~-1.21 ~ ~1.11 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 1 positioned ~-1.21 ~ ~1.11 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 2 positioned ~0.19 ~ ~-2.11 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 2 positioned ~0.19 ~ ~-2.11 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 3 positioned ~1.53 ~ ~1.99 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 3 positioned ~1.53 ~ ~1.99 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 4 positioned ~-2.8 ~ ~-0.5 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 4 positioned ~-2.8 ~ ~-0.5 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 5 positioned ~2.65 ~ ~-1.69 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 5 positioned ~2.65 ~ ~-1.69 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 6 positioned ~-0.89 ~ ~3.3 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 6 positioned ~-0.89 ~ ~3.3 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 7 positioned ~-1.69 ~ ~-3.26 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 7 positioned ~-1.69 ~ ~-3.26 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 8 positioned ~3.67 ~ ~1.34 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 8 positioned ~3.67 ~ ~1.34 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 9 positioned ~-3.82 ~ ~1.58 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 9 positioned ~-3.82 ~ ~1.58 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 10 positioned ~1.84 ~ ~-3.94 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 10 positioned ~1.84 ~ ~-3.94 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 11 positioned ~1.36 ~ ~4.34 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 11 positioned ~1.36 ~ ~4.34 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 12 positioned ~-4.1 ~ ~-2.38 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 12 positioned ~-4.1 ~ ~-2.38 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 13 positioned ~4.81 ~ ~-1.06 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 13 positioned ~4.81 ~ ~-1.06 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 14 positioned ~-2.94 ~ ~4.18 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 14 positioned ~-2.94 ~ ~4.18 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 15 positioned ~-0.68 ~ ~-5.24 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 15 positioned ~-0.68 ~ ~-5.24 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 16 positioned ~4.17 ~ ~3.51 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 16 positioned ~4.17 ~ ~3.51 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 17 positioned ~-5.61 ~ ~0.23 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 17 positioned ~-5.61 ~ ~0.23 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 18 positioned ~4.09 ~ ~-4.07 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 18 positioned ~4.09 ~ ~-4.07 run function weapons:ability/telum/blast_rain/falling
execute if score #blast weapons.calc matches 19 positioned ~-0.27 ~ ~5.92 run function weapons:ability/telum/blast_rain/landed
execute if score #coming weapons.calc matches 19 positioned ~-0.27 ~ ~5.92 run function weapons:ability/telum/blast_rain/falling
