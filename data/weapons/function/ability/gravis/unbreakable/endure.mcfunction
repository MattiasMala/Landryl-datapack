scoreboard players operation #spared weapons.calc = #damage weapons.calc
scoreboard players set #t weapons.calc 600
scoreboard players operation #spared weapons.calc *= #t weapons.calc
scoreboard players operation #spared weapons.calc /= #thousand weapons.calc
scoreboard players operation #damage weapons.calc -= #spared weapons.calc
scoreboard players operation @s weapons.a.spared += #spared weapons.calc
