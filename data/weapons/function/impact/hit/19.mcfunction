playsound minecraft:entity.evoker.cast_spell player @a ~ ~ ~ 1.0 1.0
playsound minecraft:block.respawn_anchor.deplete player @a ~ ~ ~ 0.7 1.2
particle minecraft:enchanted_hit ~ ~1.0 ~ 0.5 0.5 0.5 0.5 18 force
particle minecraft:end_rod ~ ~1.0 ~ 0.2 0.2 0.2 0.15 8 force
scoreboard players set #i.shake weapons.calc 100
scoreboard players operation @a[distance=0.0..4.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 60
scoreboard players operation @a[distance=4.0..8.0] weapons.shake > #i.shake weapons.calc
scoreboard players set #i.shake weapons.calc 30
scoreboard players operation @a[distance=8.0..12.0] weapons.shake > #i.shake weapons.calc
