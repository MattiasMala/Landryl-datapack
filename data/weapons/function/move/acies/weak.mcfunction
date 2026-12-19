execute store result score #hp weapons.calc run data get entity @s Health 200
execute store result score #full weapons.calc run attribute @s minecraft:max_health get 100
execute if score #hp weapons.calc < #full weapons.calc run scoreboard players set #force_crit weapons.calc 1
