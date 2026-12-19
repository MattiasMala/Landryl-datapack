tp @s ~ ~-0.6 ~ ~12 ~
particle minecraft:flame ~ ~0.8 ~ 0.4 0.4 0.4 0.02 6 force
particle minecraft:large_smoke ~ ~1.4 ~ 0.3 0.6 0.3 0.01 3 force
execute if score @s weapons.t.age matches 1 run playsound minecraft:entity.ghast.shoot player @a ~ ~-10 ~ 1 0.5
