playsound minecraft:entity.evoker.cast_spell player @a ~ ~ ~ 1.2 0.7
playsound minecraft:block.respawn_anchor.deplete player @a ~ ~ ~ 1.0 0.7
playsound minecraft:entity.warden.sonic_boom player @a ~ ~ ~ 0.7 1.3
particle minecraft:end_rod ~ ~1.0 ~ 0.3 0.3 0.3 0.35 30 force
particle minecraft:enchanted_hit ~ ~1.0 ~ 1.0 0.8 1.0 0.8 30 force
particle minecraft:sonic_boom ~ ~1.0 ~ 0.0 0.0 0.0 0.0 1 force
particle minecraft:flash{color: [0.85d, 0.7d, 1.0d, 1.0d]} ~ ~1.0 ~ 0 0 0 0 1 force
scoreboard players set #i.shake weapons.calc 220
scoreboard players operation @a[distance=0.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 132
scoreboard players operation @a[distance=8.0..16.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 66
scoreboard players operation @a[distance=16.0..24.0] weapons.shake > #i.shake weapons.calc
