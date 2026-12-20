execute store result score #t weapons.calc run data get entity @s transformation.scale[0] 10000
scoreboard players operation #t weapons.calc *= #vfx.times weapons.calc
scoreboard players operation #t weapons.calc /= #thousand weapons.calc
execute store result entity @s transformation.scale[0] float 0.0001 run scoreboard players get #t weapons.calc
execute if data entity @s item.components."minecraft:custom_data".grow.transformation.scale[0] run function weapons:vfx/times/nested_execute_0
execute store result score #t weapons.calc run data get entity @s transformation.scale[1] 10000
scoreboard players operation #t weapons.calc *= #vfx.times weapons.calc
scoreboard players operation #t weapons.calc /= #thousand weapons.calc
execute store result entity @s transformation.scale[1] float 0.0001 run scoreboard players get #t weapons.calc
execute if data entity @s item.components."minecraft:custom_data".grow.transformation.scale[1] run function weapons:vfx/times/nested_execute_1
execute store result score #t weapons.calc run data get entity @s transformation.scale[2] 10000
scoreboard players operation #t weapons.calc *= #vfx.times weapons.calc
scoreboard players operation #t weapons.calc /= #thousand weapons.calc
execute store result entity @s transformation.scale[2] float 0.0001 run scoreboard players get #t weapons.calc
execute if data entity @s item.components."minecraft:custom_data".grow.transformation.scale[2] run function weapons:vfx/times/nested_execute_2
execute store result score #t weapons.calc run data get entity @s transformation.translation[0] 10000
scoreboard players operation #t weapons.calc *= #vfx.times weapons.calc
scoreboard players operation #t weapons.calc /= #thousand weapons.calc
execute store result entity @s transformation.translation[0] float 0.0001 run scoreboard players get #t weapons.calc
execute if data entity @s item.components."minecraft:custom_data".grow.transformation.translation[0] run function weapons:vfx/times/nested_execute_3
execute store result score #t weapons.calc run data get entity @s transformation.translation[1] 10000
scoreboard players operation #t weapons.calc *= #vfx.times weapons.calc
scoreboard players operation #t weapons.calc /= #thousand weapons.calc
execute store result entity @s transformation.translation[1] float 0.0001 run scoreboard players get #t weapons.calc
execute if data entity @s item.components."minecraft:custom_data".grow.transformation.translation[1] run function weapons:vfx/times/nested_execute_4
execute store result score #t weapons.calc run data get entity @s transformation.translation[2] 10000
scoreboard players operation #t weapons.calc *= #vfx.times weapons.calc
scoreboard players operation #t weapons.calc /= #thousand weapons.calc
execute store result entity @s transformation.translation[2] float 0.0001 run scoreboard players get #t weapons.calc
execute if data entity @s item.components."minecraft:custom_data".grow.transformation.translation[2] run function weapons:vfx/times/nested_execute_5
