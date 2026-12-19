execute store result score #x weapons.calc run data get entity @s Pos[0] 100
execute store result score #z weapons.calc run data get entity @s Pos[2] 100
execute unless score @s weapons.a.infield matches 1.. run function weapons:ability/hasta/spearfield/enter
scoreboard players operation #dx weapons.calc = #x weapons.calc
scoreboard players operation #dx weapons.calc -= @s weapons.a.field_x
scoreboard players operation #dz weapons.calc = #z weapons.calc
scoreboard players operation #dz weapons.calc -= @s weapons.a.field_z
scoreboard players set #t weapons.calc -1
execute if score #dx weapons.calc matches ..-1 run scoreboard players operation #dx weapons.calc *= #t weapons.calc
execute if score #dz weapons.calc matches ..-1 run scoreboard players operation #dz weapons.calc *= #t weapons.calc
scoreboard players operation #long weapons.calc = #dx weapons.calc
scoreboard players operation #long weapons.calc > #dz weapons.calc
scoreboard players operation #short weapons.calc = #dx weapons.calc
scoreboard players operation #short weapons.calc < #dz weapons.calc
scoreboard players set #t weapons.calc 4
scoreboard players operation #short weapons.calc *= #t weapons.calc
scoreboard players operation #short weapons.calc /= #ten weapons.calc
scoreboard players operation #long weapons.calc += #short weapons.calc
scoreboard players operation @s weapons.a.walked += #long weapons.calc
scoreboard players operation @s weapons.a.field_x = #x weapons.calc
scoreboard players operation @s weapons.a.field_z = #z weapons.calc
scoreboard players set @s weapons.a.infield 2
tag @s add weapons.marked
execute if score @s weapons.a.walked matches 100.. run tag @s add weapons.target
execute if score @s weapons.a.walked matches 100.. run scoreboard players remove @s weapons.a.walked 100
