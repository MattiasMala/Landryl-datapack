execute unless score @s weapons.attack matches 5 run return 0
scoreboard players set #t weapons.calc 850
scoreboard players operation #p.damage weapons.calc *= #t weapons.calc
scoreboard players operation #p.damage weapons.calc /= #thousand weapons.calc
