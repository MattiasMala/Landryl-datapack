playsound minecraft:block.beacon.power_select player @a ~ ~ ~ 0.9 1.2
playsound minecraft:block.bell.use player @a ~ ~ ~ 0.6 0.8
particle minecraft:end_rod ~ ~1.0 ~ 0.3 0.6 0.3 0.15 16 force
particle minecraft:flash{color: [1.0d, 0.95d, 0.7d, 1.0d]} ~ ~1.0 ~ 0 0 0 0 1 force
execute unless score #displays weapons.option matches 0 rotated ~ 0 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/ground/2
scoreboard players set #i.shake weapons.calc 100
scoreboard players operation @a[distance=0.0..4.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 60
scoreboard players operation @a[distance=4.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 30
scoreboard players operation @a[distance=8.0..12.0] weapons.shake > #i.shake weapons.calc
