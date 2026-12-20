scoreboard players set #t weapons.calc 50
scoreboard players operation #t weapons.calc *= @s weapons.a.defied
scoreboard players set #boost weapons.calc 1000
scoreboard players operation #boost weapons.calc -= #t weapons.calc
function weapons:ability/efficiency/boost
scoreboard players operation #damage weapons.calc *= #boost weapons.calc
scoreboard players operation #damage weapons.calc /= #thousand weapons.calc
