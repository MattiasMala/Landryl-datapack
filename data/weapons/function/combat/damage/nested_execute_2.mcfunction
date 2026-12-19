execute if score #mode weapons.calc matches 0 run function weapons:combat/roll
execute if score #mode weapons.calc matches 1 run scoreboard players operation #base weapons.calc = #min weapons.calc
execute if score #mode weapons.calc matches 1 run scoreboard players operation #base weapons.calc += #max weapons.calc
scoreboard players operation #boost weapons.calc = #sharp weapons.calc
scoreboard players set #raw weapons.calc 0
scoreboard players operation #t weapons.calc = #in.waterDamage weapons.calc
scoreboard players operation #t weapons.calc *= #ten weapons.calc
scoreboard players operation #boost weapons.calc += #t weapons.calc
scoreboard players operation #raw weapons.calc += #in.rawWaterDamage weapons.calc
scoreboard players add #boost weapons.calc 1000
execute if score #boost weapons.calc matches ..-1 run scoreboard players set #boost weapons.calc 0
scoreboard players operation #raw weapons.calc *= #scale weapons.calc
scoreboard players operation #hit.water weapons.calc = #base weapons.calc
scoreboard players operation #hit.water weapons.calc += #raw weapons.calc
scoreboard players operation #hit.water weapons.calc *= #boost weapons.calc
scoreboard players operation #hit.water weapons.calc /= #thousand weapons.calc
scoreboard players operation #hit.water weapons.calc *= #crit_factor weapons.calc
scoreboard players operation #hit.water weapons.calc /= #thousand weapons.calc
execute if score #hit.water weapons.calc matches ..-1 run scoreboard players set #hit.water weapons.calc 0
scoreboard players operation #total weapons.calc += #hit.water weapons.calc
