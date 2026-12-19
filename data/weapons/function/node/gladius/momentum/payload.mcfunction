execute unless score @s weapons.node.gladius.momentum matches 1.. run return 0
execute unless score @s weapons.attack matches 4 run return 0
scoreboard players set #t weapons.calc 60
scoreboard players operation #t weapons.calc *= @s weapons.node.gladius.momentum
scoreboard players add #t weapons.calc 1000
scoreboard players operation #p.damage weapons.calc *= #t weapons.calc
scoreboard players operation #p.damage weapons.calc /= #thousand weapons.calc
