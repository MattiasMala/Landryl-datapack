execute unless score @s weapons.node.focus.benediction matches 1.. run return 0
execute unless score @s weapons.attack matches 1 run return 0
scoreboard players set #t weapons.calc 800
scoreboard players operation #hit_damage weapons.calc *= #t weapons.calc
scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc
