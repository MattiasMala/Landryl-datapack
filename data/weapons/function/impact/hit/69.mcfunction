playsound minecraft:entity.warden.attack_impact player @a ~ ~ ~ 1.0 0.7
playsound minecraft:entity.wither.break_block player @a ~ ~ ~ 0.5 0.8
particle minecraft:sculk_soul ~ ~1.0 ~ 0.5 0.5 0.5 0.05 10 force
particle minecraft:smoke ~ ~1.0 ~ 0.5 0.6 0.5 0.04 24 force
scoreboard players set #i.shake weapons.calc 100
scoreboard players operation @a[distance=0.0..4.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 60
scoreboard players operation @a[distance=4.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 30
scoreboard players operation @a[distance=8.0..12.0] weapons.shake > #i.shake weapons.calc
