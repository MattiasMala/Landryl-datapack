playsound minecraft:entity.lightning_bolt.impact player @a ~ ~ ~ 1.0 1.0
playsound minecraft:entity.lightning_bolt.thunder player @a ~ ~ ~ 0.6 1.3
particle minecraft:electric_spark ~ ~0.8 ~ 0.6 0.9 0.6 1.0 20 force
particle minecraft:flash{color: [0.8d, 0.9d, 1.0d, 1.0d]} ~ ~1.0 ~ 0 0 0 0 1 force
execute unless score #displays weapons.option matches 0 rotated ~ 0 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/ground/7
scoreboard players set #i.shake weapons.calc 100
scoreboard players operation @a[distance=0.0..4.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 60
scoreboard players operation @a[distance=4.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 30
scoreboard players operation @a[distance=8.0..12.0] weapons.shake > #i.shake weapons.calc
