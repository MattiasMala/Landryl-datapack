playsound minecraft:entity.warden.attack_impact player @a ~ ~ ~ 0.8 1.0
particle minecraft:sculk_soul ~ ~1.0 ~ 0.3 0.4 0.3 0.03 4 force
scoreboard players set #i.shake weapons.calc 35
scoreboard players operation @a[distance=0.0..1.7] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 21
scoreboard players operation @a[distance=1.7..3.3] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 10
scoreboard players operation @a[distance=3.3..5.0] weapons.shake > #i.shake weapons.calc
