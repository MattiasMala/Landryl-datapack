function weapons:ability/range/caster
function weapons:node/gladius/hallowed_ground/base
scoreboard players operation #reach weapons.calc *= #range weapons.calc
scoreboard players operation #reach weapons.calc /= #hundred weapons.calc
execute store result storage weapons:tmp hallow.far double 0.001 run scoreboard players get #reach weapons.calc
