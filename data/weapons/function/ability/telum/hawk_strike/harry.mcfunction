execute unless score #p.arrow weapons.calc matches 1 run return 0
execute unless score @s weapons.a.harried.by = #p.owner weapons.calc run return 0
scoreboard players set #t weapons.calc 1200
scoreboard players operation #hit_damage weapons.calc *= #t weapons.calc
scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc
