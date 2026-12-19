scoreboard players operation #s.factor weapons.calc = #p.factor weapons.calc
scoreboard players operation #blast.far weapons.calc = #p.burst weapons.calc
scoreboard players operation #blast.far weapons.calc *= #thousand weapons.calc
execute store result storage weapons:tmp saboteur.far double 0.001 run scoreboard players get #blast.far weapons.calc
function weapons:node/telum/blasts/done
