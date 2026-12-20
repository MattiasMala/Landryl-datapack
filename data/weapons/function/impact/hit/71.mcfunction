playsound minecraft:entity.lightning_bolt.impact player @a ~ ~ ~ 0.6 1.4
particle minecraft:electric_spark ~ ~0.8 ~ 0.3 0.6 0.3 0.6 8 force
execute unless score #displays weapons.option matches 0 rotated ~ 0 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/ground/19
scoreboard players set #i.shake weapons.calc 35
scoreboard players operation @a[distance=0.0..1.7] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 21
scoreboard players operation @a[distance=1.7..3.3] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 10
scoreboard players operation @a[distance=3.3..5.0] weapons.shake > #i.shake weapons.calc
