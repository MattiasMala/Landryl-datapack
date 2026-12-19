scoreboard players set #t weapons.calc 50
scoreboard players operation #t weapons.calc *= @s weapons.a.defied
scoreboard players set #n weapons.calc 1000
scoreboard players operation #n weapons.calc -= #t weapons.calc
scoreboard players operation #damage weapons.calc *= #n weapons.calc
scoreboard players operation #damage weapons.calc /= #thousand weapons.calc
