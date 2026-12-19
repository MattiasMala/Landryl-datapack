execute unless score @s weapons.node.gravis.tremor matches 1.. run return 0
execute unless score @s weapons.attack matches 5 run return 0
execute store result score #y weapons.calc run data get entity @s Pos[1] 1
execute if score @s weapons.a.leap matches 1 run scoreboard players operation @s weapons.a.tremor.peak = #y weapons.calc
scoreboard players operation @s weapons.a.tremor.peak > #y weapons.calc
