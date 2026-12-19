execute if score #one.hp weapons.calc >= #one.max weapons.calc run return run function weapons:node/telum/one_shot/double
scoreboard players set #t weapons.calc 900
scoreboard players operation #hit_damage weapons.calc *= #t weapons.calc
scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc
