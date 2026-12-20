playsound minecraft:item.mace.smash_ground player @a ~ ~ ~ 0.8 0.9
particle minecraft:dust_plume ~ ~0.2 ~ 0.6 0.1 0.6 0.02 8 force
execute unless score #displays weapons.option matches 0 rotated ~ 0 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/ground/19
scoreboard players set #i.shake weapons.calc 35
scoreboard players operation @a[distance=0.0..1.7] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 21
scoreboard players operation @a[distance=1.7..3.3] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 10
scoreboard players operation @a[distance=3.3..5.0] weapons.shake > #i.shake weapons.calc
