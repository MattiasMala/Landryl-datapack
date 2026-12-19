scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 10
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute if score #t weapons.calc matches 1 run particle minecraft:note ~ ~0.5 ~ 0 0 0 1 1 force
