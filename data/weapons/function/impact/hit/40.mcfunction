playsound minecraft:entity.firework_rocket.large_blast player @a ~ ~ ~ 1.0 0.6
playsound minecraft:entity.warden.sonic_boom player @a ~ ~ ~ 0.8 1.2
playsound minecraft:entity.generic.explode player @a ~ ~ ~ 0.6 1.4
particle minecraft:sonic_boom ~ ~1.4 ~ 0.0 0.0 0.0 0.0 1 force
particle minecraft:gust_emitter_small ~ ~1.4 ~ 0.0 0.0 0.0 0.0 1 force
particle minecraft:flash{color: [1.0d, 1.0d, 1.0d, 1.0d]} ~ ~1.4 ~ 0 0 0 0 1 force
scoreboard players set #i.shake weapons.calc 220
scoreboard players operation @a[distance=0.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 132
scoreboard players operation @a[distance=8.0..16.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 66
scoreboard players operation @a[distance=16.0..24.0] weapons.shake > #i.shake weapons.calc
