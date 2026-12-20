playsound minecraft:item.mace.smash_ground_heavy player @a ~ ~ ~ 1.0 0.8
playsound minecraft:entity.generic.explode player @a ~ ~ ~ 0.5 0.6
particle minecraft:dust_plume ~ ~0.2 ~ 1.5 0.1 1.5 0.03 24 force
particle minecraft:explosion ~ ~0.5 ~ 0.0 0.0 0.0 0.0 1 force
execute unless score #displays weapons.option matches 0 rotated ~ 0 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/ground/21
scoreboard players set #i.shake weapons.calc 100
scoreboard players operation @a[distance=0.0..4.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 60
scoreboard players operation @a[distance=4.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 30
scoreboard players operation @a[distance=8.0..12.0] weapons.shake > #i.shake weapons.calc
