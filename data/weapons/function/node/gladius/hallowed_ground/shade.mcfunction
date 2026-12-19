execute unless score @s weapons.a.hallowed_ground.wider matches 1.. run return 0
scoreboard players operation #reach weapons.calc = @s weapons.a.hallowed_ground.wider
scoreboard players operation #reach weapons.calc *= #thousand weapons.calc
scoreboard players add #reach weapons.calc 4000
execute store result storage weapons:tmp hallow.far double 0.001 run scoreboard players get #reach weapons.calc
function weapons:node/gladius/hallowed_ground/shade_on with storage weapons:tmp hallow
