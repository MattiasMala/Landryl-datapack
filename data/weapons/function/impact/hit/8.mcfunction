playsound minecraft:entity.warden.attack_impact player @a ~ ~ ~ 1.3 0.5
playsound minecraft:entity.wither.break_block player @a ~ ~ ~ 0.9 0.6
playsound minecraft:entity.warden.sonic_boom player @a ~ ~ ~ 0.8 0.6
particle minecraft:sculk_soul ~ ~1.0 ~ 1.2 0.8 1.2 0.08 24 force
particle minecraft:large_smoke ~ ~1.0 ~ 1.5 0.8 1.5 0.05 40 force
particle minecraft:flash{color: [0.6d, 0.4d, 0.9d, 1.0d]} ~ ~1.0 ~ 0 0 0 0 1 force
scoreboard players set #i.shake weapons.calc 220
scoreboard players operation @a[distance=0.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 132
scoreboard players operation @a[distance=8.0..16.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 66
scoreboard players operation @a[distance=16.0..24.0] weapons.shake > #i.shake weapons.calc
