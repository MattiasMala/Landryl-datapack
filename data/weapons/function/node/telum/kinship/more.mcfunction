execute unless score #p.pet weapons.calc matches 1 run return 0
execute unless score @s weapons.attack matches 2 run return 0
scoreboard players set #kinship weapons.calc 80
scoreboard players operation #kinship weapons.calc *= @s weapons.node.telum.kinship
scoreboard players operation #s.factor weapons.calc += #kinship weapons.calc
