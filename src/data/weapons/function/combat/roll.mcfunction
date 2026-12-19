# #min..#max → #base, uniform.
execute store result score #base weapons.calc run random value 0..2147483646
scoreboard players operation #span weapons.calc = #max weapons.calc
scoreboard players operation #span weapons.calc -= #min weapons.calc
scoreboard players add #span weapons.calc 1
scoreboard players operation #base weapons.calc %= #span weapons.calc
scoreboard players operation #base weapons.calc += #min weapons.calc
