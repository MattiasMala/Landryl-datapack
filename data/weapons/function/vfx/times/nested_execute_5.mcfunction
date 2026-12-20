execute store result score #t weapons.calc run data get entity @s item.components."minecraft:custom_data".grow.transformation.translation[2] 10000
scoreboard players operation #t weapons.calc *= #vfx.times weapons.calc
scoreboard players operation #t weapons.calc /= #thousand weapons.calc
execute store result entity @s item.components."minecraft:custom_data".grow.transformation.translation[2] float 0.0001 run scoreboard players get #t weapons.calc
