execute if score #mode weapons.calc matches 0 run function weapons:combat/roll
execute if score #mode weapons.calc matches 1 run scoreboard players operation #base weapons.calc = #min weapons.calc
execute if score #mode weapons.calc matches 1 run scoreboard players operation #base weapons.calc += #max weapons.calc
scoreboard players operation #boost weapons.calc = #sharp weapons.calc
scoreboard players set #raw weapons.calc 0
scoreboard players operation #t weapons.calc = #in.darknessDamage weapons.calc
scoreboard players operation #t weapons.calc *= #ten weapons.calc
scoreboard players operation #boost weapons.calc += #t weapons.calc
scoreboard players operation #raw weapons.calc += #in.rawDarknessDamage weapons.calc
scoreboard players add #boost weapons.calc 1000
execute if score #boost weapons.calc matches ..-1 run scoreboard players set #boost weapons.calc 0
scoreboard players operation #raw weapons.calc *= #scale weapons.calc
scoreboard players operation #hit.darkness weapons.calc = #base weapons.calc
scoreboard players operation #hit.darkness weapons.calc += #raw weapons.calc
scoreboard players operation #hit.darkness weapons.calc *= #boost weapons.calc
scoreboard players operation #hit.darkness weapons.calc /= #thousand weapons.calc
scoreboard players operation #hit.darkness weapons.calc *= #crit_factor weapons.calc
scoreboard players operation #hit.darkness weapons.calc /= #thousand weapons.calc
scoreboard players set #type_factor weapons.calc 40
scoreboard players operation #type_factor weapons.calc *= #in.pieces.darkness weapons.calc
scoreboard players add #type_factor weapons.calc 1000
scoreboard players operation #hit.darkness weapons.calc *= #type_factor weapons.calc
scoreboard players operation #hit.darkness weapons.calc /= #thousand weapons.calc
execute if score #hit.darkness weapons.calc matches ..-1 run scoreboard players set #hit.darkness weapons.calc 0
scoreboard players operation #total weapons.calc += #hit.darkness weapons.calc
