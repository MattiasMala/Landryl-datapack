execute store result score #pitch weapons.calc run data get entity @s Rotation[1]
scoreboard players add #pitch weapons.calc 97
scoreboard players set #t weapons.calc 15
scoreboard players operation #pitch weapons.calc /= #t weapons.calc
scoreboard players operation #launch weapons.calc += #pitch weapons.calc
