execute store result score #hp weapons.calc run data get entity @s Health 1000
execute store result score #full weapons.calc run attribute @s minecraft:max_health get 1
execute if score #full weapons.calc matches ..0 run return 0
scoreboard players operation #hp weapons.calc /= #full weapons.calc
scoreboard players set #missing weapons.calc 1000
scoreboard players operation #missing weapons.calc -= #hp weapons.calc
execute if score #missing weapons.calc matches ..-1 run scoreboard players set #missing weapons.calc 0
