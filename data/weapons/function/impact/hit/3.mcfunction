playsound minecraft:item.trident.hit player @a ~ ~ ~ 1.0 0.8
playsound minecraft:entity.player.attack.knockback player @a ~ ~ ~ 0.8 0.7
particle minecraft:crit ~ ~1.0 ~ 0.3 0.4 0.3 0.6 14 force
particle minecraft:gust ~ ~1.0 ~ 0.0 0.0 0.0 0.0 1 force
scoreboard players set #i.shake weapons.calc 100
scoreboard players operation @a[distance=0.0..4.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 60
scoreboard players operation @a[distance=4.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 30
scoreboard players operation @a[distance=8.0..12.0] weapons.shake > #i.shake weapons.calc
