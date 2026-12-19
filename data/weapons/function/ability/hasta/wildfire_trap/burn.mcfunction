particle minecraft:flame ~ ~0.2 ~ 1.8 0.1 1.8 0.01 5
particle minecraft:smoke ~ ~0.6 ~ 1.8 0.3 1.8 0.01 2
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 10
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute if score #t weapons.calc matches 1 as @e[distance=..4, type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] run data modify entity @s Fire set value 40s
