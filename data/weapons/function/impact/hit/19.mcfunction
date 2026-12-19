playsound minecraft:block.beacon.power_select player @a ~ ~ ~ 0.6 1.6
particle minecraft:end_rod ~ ~1.0 ~ 0.2 0.4 0.2 0.08 6 force
scoreboard players set #i.shake weapons.calc 35
scoreboard players operation @a[distance=0.0..1.7] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 21
scoreboard players operation @a[distance=1.7..3.3] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 10
scoreboard players operation @a[distance=3.3..5.0] weapons.shake > #i.shake weapons.calc
