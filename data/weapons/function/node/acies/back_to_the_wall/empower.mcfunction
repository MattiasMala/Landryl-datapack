execute unless score @s weapons.node.acies.back_to_the_wall matches 1.. run return 0
execute unless score @s weapons.attack matches 3 run return 0
scoreboard players operation #wall.bonus weapons.calc = #p.damage weapons.calc
scoreboard players set #wall.t weapons.calc 200
scoreboard players operation #wall.bonus weapons.calc *= #wall.t weapons.calc
scoreboard players operation #wall.bonus weapons.calc /= #thousand weapons.calc
scoreboard players operation #p.damage weapons.calc += #wall.bonus weapons.calc
