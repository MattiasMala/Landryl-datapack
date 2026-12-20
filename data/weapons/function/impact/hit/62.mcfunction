playsound minecraft:item.mace.smash_ground_heavy player @a ~ ~ ~ 1.6 0.6
playsound minecraft:entity.generic.explode player @a ~ ~ ~ 1.2 0.5
playsound minecraft:entity.wither.break_block player @a ~ ~ ~ 0.8 0.6
playsound minecraft:entity.lightning_bolt.thunder player @a ~ ~ ~ 0.5 0.5
particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ 3.0 0.2 3.0 0.03 30 force
particle minecraft:dust_plume ~ ~0.2 ~ 3.0 0.2 3.0 0.05 60 force
particle minecraft:explosion_emitter ~ ~0.5 ~ 0.0 0.0 0.0 0.0 1 force
particle minecraft:flash{color: [1.0d, 1.0d, 1.0d, 1.0d]} ~ ~1.0 ~ 0 0 0 0 1 force
execute unless score #displays weapons.option matches 0 rotated ~ 0 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/ground/27
scoreboard players set #i.shake weapons.calc 220
scoreboard players operation @a[distance=0.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 132
scoreboard players operation @a[distance=8.0..16.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 66
scoreboard players operation @a[distance=16.0..24.0] weapons.shake > #i.shake weapons.calc
