execute unless score @s weapons.attack matches 5 run return 0
scoreboard players set #t weapons.calc 800
scoreboard players operation #damage weapons.calc *= #t weapons.calc
scoreboard players operation #damage weapons.calc /= #thousand weapons.calc
