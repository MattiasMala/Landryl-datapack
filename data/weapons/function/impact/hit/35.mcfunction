playsound minecraft:entity.generic.explode player @a ~ ~ ~ 0.5 1.4
particle minecraft:explosion ~ ~0.5 ~ 0.0 0.0 0.0 0.0 1 force
particle minecraft:smoke ~ ~0.5 ~ 0.3 0.3 0.3 0.05 8 force
execute unless score #displays weapons.option matches 0 rotated ~ 0 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/ground/19
scoreboard players set #i.shake weapons.calc 35
scoreboard players operation @a[distance=0.0..1.7] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 21
scoreboard players operation @a[distance=1.7..3.3] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 10
scoreboard players operation @a[distance=3.3..5.0] weapons.shake > #i.shake weapons.calc
