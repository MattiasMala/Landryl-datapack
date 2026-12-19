execute if score @s weapons.node.telum.demolitionist matches 1.. if score @s weapons.attack matches 2 run function weapons:node/telum/demolitionist/grow
function weapons:ability/range
scoreboard players operation #blast.far weapons.calc = #blast.reach weapons.calc
scoreboard players operation #blast.far weapons.calc *= #range weapons.calc
scoreboard players operation #blast.far weapons.calc /= #hundred weapons.calc
execute store result storage weapons:tmp saboteur.far double 0.001 run scoreboard players get #blast.far weapons.calc
