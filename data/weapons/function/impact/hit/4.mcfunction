playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 1.0 0.7
playsound minecraft:item.trident.hit player @a ~ ~ ~ 0.7 0.7
particle minecraft:crit ~ ~1.0 ~ 0.4 0.5 0.4 0.5 14 force
particle minecraft:sweep_attack ~ ~1.0 ~ 0.0 0.0 0.0 0.0 1 force
scoreboard players set #i.shake weapons.calc 100
scoreboard players operation @a[distance=0.0..4.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 60
scoreboard players operation @a[distance=4.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 30
scoreboard players operation @a[distance=8.0..12.0] weapons.shake > #i.shake weapons.calc
