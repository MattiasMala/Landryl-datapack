scoreboard players operation #t weapons.calc = @s weapons.a.umbral
scoreboard players set #n weapons.calc 10
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute if score #t weapons.calc matches 0 run function weapons:ability/acies/umbral_blades/cut
