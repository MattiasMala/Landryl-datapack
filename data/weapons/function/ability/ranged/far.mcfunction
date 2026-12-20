scoreboard players operation #reach weapons.calc *= #range weapons.calc
scoreboard players operation #reach weapons.calc /= #hundred weapons.calc
execute store result storage weapons:tmp reaching.far double 0.001 run scoreboard players get #reach weapons.calc
function weapons:ability/ranged/tag with storage weapons:tmp reaching
