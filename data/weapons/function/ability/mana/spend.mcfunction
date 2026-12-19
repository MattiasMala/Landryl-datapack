execute if score #mana_cost weapons.calc matches ..0 run return 0
function weapons:node/hasta/blood_pact/active
execute if score #blood_pact weapons.calc matches 1 run return run function weapons:ability/mana/spend/health
scoreboard players operation #t weapons.calc = #mana_cost weapons.calc
scoreboard players operation #t weapons.calc *= #thousand weapons.calc
scoreboard players operation @s weapons.a.mana_spent = #t weapons.calc
scoreboard players operation @s weapons.mana -= #t weapons.calc
execute if score @s weapons.mana matches ..-1 run scoreboard players set @s weapons.mana 0
