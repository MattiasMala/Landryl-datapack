playsound minecraft:entity.generic.explode player @a ~ ~ ~ 1.6 0.5
playsound minecraft:entity.dragon_fireball.explode player @a ~ ~ ~ 1.2 0.6
playsound minecraft:entity.wither.break_block player @a ~ ~ ~ 0.8 0.5
particle minecraft:explosion_emitter ~ ~0.5 ~ 0.0 0.0 0.0 0.0 1 force
particle minecraft:lava ~ ~0.3 ~ 2.0 0.3 2.0 0.0 20 force
particle minecraft:large_smoke ~ ~0.8 ~ 2.5 0.8 2.5 0.06 40 force
particle minecraft:flash{color: [1.0d, 0.85d, 0.6d, 1.0d]} ~ ~1.0 ~ 0 0 0 0 1 force
execute unless score #displays weapons.option matches 0 rotated ~ 0 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/ground/13
scoreboard players set #i.shake weapons.calc 220
scoreboard players operation @a[distance=0.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 132
scoreboard players operation @a[distance=8.0..16.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 66
scoreboard players operation @a[distance=16.0..24.0] weapons.shake > #i.shake weapons.calc
