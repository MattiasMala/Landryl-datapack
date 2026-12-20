playsound minecraft:block.beacon.power_select player @a ~ ~ ~ 1.2 0.8
playsound minecraft:block.bell.use player @a ~ ~ ~ 1.0 0.5
playsound minecraft:entity.lightning_bolt.thunder player @a ~ ~ ~ 0.7 1.4
particle minecraft:end_rod ~ ~1.0 ~ 0.5 1.0 0.5 0.3 36 force
particle minecraft:firework ~ ~1.2 ~ 0.2 0.2 0.2 0.25 24 force
particle minecraft:flash{color: [1.0d, 0.95d, 0.7d, 1.0d]} ~ ~1.0 ~ 0 0 0 0 1 force
scoreboard players set #i.shake weapons.calc 220
scoreboard players operation @a[distance=0.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 132
scoreboard players operation @a[distance=8.0..16.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 66
scoreboard players operation @a[distance=16.0..24.0] weapons.shake > #i.shake weapons.calc
