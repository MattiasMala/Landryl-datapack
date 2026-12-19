scoreboard players operation #t weapons.calc = @s weapons.a.challenge
scoreboard players set #n weapons.calc 20
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute if score #t weapons.calc matches 0 run function weapons:ability/gravis/challenge/count
execute if score @s weapons.a.challenge matches 1 run scoreboard players set @s weapons.a.defied 0
