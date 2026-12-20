scoreboard players set #boost weapons.calc 1400
function weapons:ability/efficiency/boost
scoreboard players operation #s.factor weapons.calc *= #boost weapons.calc
scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
