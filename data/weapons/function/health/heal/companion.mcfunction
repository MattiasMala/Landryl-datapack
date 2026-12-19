execute store result score #max weapons.calc run attribute @s minecraft:max_health get 100
scoreboard players operation #heal weapons.calc = #max weapons.calc
scoreboard players operation #heal weapons.calc *= #delta weapons.calc
scoreboard players set #t weapons.calc 2000
scoreboard players operation #heal weapons.calc /= #t weapons.calc
execute store result score #now weapons.calc run data get entity @s Health 1000
scoreboard players add #now weapons.calc 5
scoreboard players set #t weapons.calc 10
scoreboard players operation #now weapons.calc /= #t weapons.calc
scoreboard players operation #now weapons.calc += #heal weapons.calc
scoreboard players operation #now weapons.calc < #max weapons.calc
execute store result entity @s Health float 0.01 run scoreboard players get #now weapons.calc
