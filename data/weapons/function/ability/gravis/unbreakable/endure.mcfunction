scoreboard players operation #spared weapons.calc = #damage weapons.calc
scoreboard players set #boost weapons.calc 400
function weapons:ability/efficiency/boost
scoreboard players set #t weapons.calc 1000
scoreboard players operation #t weapons.calc -= #boost weapons.calc
scoreboard players operation #spared weapons.calc *= #t weapons.calc
scoreboard players operation #spared weapons.calc /= #thousand weapons.calc
scoreboard players operation #damage weapons.calc -= #spared weapons.calc
scoreboard players operation @s weapons.a.spared += #spared weapons.calc
