scoreboard players operation #amount weapons.calc = @s weapons.a.sunder_health
scoreboard players operation #amount weapons.calc -= #now weapons.calc
scoreboard players operation #t weapons.calc = @s weapons.a.sunder_taken
scoreboard players remove #t weapons.calc 1000
scoreboard players operation #amount weapons.calc *= #t weapons.calc
scoreboard players operation #amount weapons.calc /= #thousand weapons.calc
scoreboard players set #t weapons.calc 25
scoreboard players operation #amount weapons.calc *= #t weapons.calc
scoreboard players operation #amount weapons.calc /= #thousand weapons.calc
execute if score #amount weapons.calc matches ..0 run return 0
execute store result storage weapons:tmp exposed.amount float 0.04 run scoreboard players get #amount weapons.calc
function weapons:ability/gladius/sunder/more with storage weapons:tmp exposed
