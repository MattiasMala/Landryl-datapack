playsound minecraft:entity.ender_dragon.growl player @a ~ ~ ~ 0.8 0.8
playsound minecraft:entity.ravager.roar player @a ~ ~ ~ 1.0 0.5
playsound minecraft:entity.warden.sonic_boom player @a ~ ~ ~ 0.6 0.6
particle minecraft:gust_emitter_large ~ ~1.0 ~ 0.0 0.0 0.0 0.0 1 force
particle minecraft:sonic_boom ~ ~1.0 ~ 0.0 0.0 0.0 0.0 1 force
particle minecraft:dust_plume ~ ~0.2 ~ 3.0 0.1 3.0 0.05 40 force
scoreboard players set #i.shake weapons.calc 220
scoreboard players operation @a[distance=0.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 132
scoreboard players operation @a[distance=8.0..16.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 66
scoreboard players operation @a[distance=16.0..24.0] weapons.shake > #i.shake weapons.calc
