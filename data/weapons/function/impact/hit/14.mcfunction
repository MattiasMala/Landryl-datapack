playsound minecraft:entity.generic.explode player @a ~ ~ ~ 1.0 0.9
playsound minecraft:entity.dragon_fireball.explode player @a ~ ~ ~ 0.6 0.8
particle minecraft:explosion ~ ~0.6 ~ 0.8 0.4 0.8 0.0 4 force
particle minecraft:lava ~ ~0.3 ~ 0.6 0.2 0.6 0.0 8 force
particle minecraft:flash{color: [1.0d, 0.85d, 0.6d, 1.0d]} ~ ~1.0 ~ 0 0 0 0 1 force
execute unless score #displays weapons.option matches 0 rotated ~ 0 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/ground/5
scoreboard players set #i.shake weapons.calc 100
scoreboard players operation @a[distance=0.0..4.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 60
scoreboard players operation @a[distance=4.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 30
scoreboard players operation @a[distance=8.0..12.0] weapons.shake > #i.shake weapons.calc
