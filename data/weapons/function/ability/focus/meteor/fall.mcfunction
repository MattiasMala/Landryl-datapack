tp @s ~ ~-0.6 ~ ~12 ~
execute at @s unless predicate weapons:free run return run function weapons:ability/focus/meteor/landed
particle minecraft:flame ~ ~0.8 ~ 0.4 0.4 0.4 0.02 6 force
particle minecraft:large_smoke ~ ~1.4 ~ 0.3 0.6 0.3 0.01 3 force
execute if score @s weapons.t.age matches 1 run playsound minecraft:entity.ghast.shoot player @a ~ ~-10 ~ 1 0.5
execute at @s positioned ~-1 ~-1 ~-1 if entity @e[dx=1, dy=1, dz=1, type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] run return run function weapons:ability/focus/meteor/met
execute at @s positioned ~-1 ~-1 ~-1 if entity @e[dx=1, dy=1, dz=1, type=minecraft:armor_stand, tag=weapons.dummy] run function weapons:ability/focus/meteor/met
