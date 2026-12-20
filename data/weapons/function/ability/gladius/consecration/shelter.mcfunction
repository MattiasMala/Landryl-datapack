scoreboard players set #boost weapons.calc 850
function weapons:ability/efficiency/boost
scoreboard players operation #damage weapons.calc *= #boost weapons.calc
scoreboard players operation #damage weapons.calc /= #thousand weapons.calc
