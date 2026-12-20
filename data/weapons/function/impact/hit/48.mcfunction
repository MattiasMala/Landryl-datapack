playsound minecraft:entity.ender_dragon.flap player @a ~ ~ ~ 1.0 0.5
playsound minecraft:entity.ravager.roar player @a ~ ~ ~ 0.6 0.6
particle minecraft:gust_emitter_small ~ ~1.0 ~ 0.0 0.0 0.0 0.0 1 force
particle minecraft:dust_plume ~ ~0.2 ~ 1.5 0.1 1.5 0.03 16 force
scoreboard players set #i.shake weapons.calc 100
scoreboard players operation @a[distance=0.0..4.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 60
scoreboard players operation @a[distance=4.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 30
scoreboard players operation @a[distance=8.0..12.0] weapons.shake > #i.shake weapons.calc
