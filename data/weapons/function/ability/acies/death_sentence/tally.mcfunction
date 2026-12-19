execute unless score @s weapons.a.sentenced.by = #p.owner weapons.calc run return 0
scoreboard players operation @s weapons.a.sentence_sum += #dealt weapons.calc
