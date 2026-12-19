playsound minecraft:entity.generic.splash player @a ~ ~ ~ 1.4 0.5
playsound minecraft:item.trident.riptide_3 player @a ~ ~ ~ 1.0 0.6
playsound minecraft:entity.generic.explode player @a ~ ~ ~ 0.7 0.6
particle minecraft:splash ~ ~0.3 ~ 3.0 0.4 3.0 0.4 140 force
particle minecraft:cloud ~ ~0.6 ~ 2.5 0.4 2.5 0.08 30 force
particle minecraft:gust_emitter_small ~ ~1.0 ~ 0.0 0.0 0.0 0.0 1 force
execute unless score #displays weapons.option matches 0 rotated ~ 0 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/ground/10
scoreboard players set #i.shake weapons.calc 220
scoreboard players operation @a[distance=0.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 132
scoreboard players operation @a[distance=8.0..16.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 66
scoreboard players operation @a[distance=16.0..24.0] weapons.shake > #i.shake weapons.calc
