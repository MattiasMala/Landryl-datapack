playsound minecraft:entity.ender_dragon.flap player @a ~ ~ ~ 0.8 0.7
particle minecraft:gust ~ ~1.0 ~ 0.0 0.0 0.0 0.0 1 force
scoreboard players set #i.shake weapons.calc 35
scoreboard players operation @a[distance=0.0..1.7] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 21
scoreboard players operation @a[distance=1.7..3.3] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 10
scoreboard players operation @a[distance=3.3..5.0] weapons.shake > #i.shake weapons.calc
