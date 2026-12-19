execute unless score @s weapons.attack matches 3 run return 0
execute unless score @s weapons.node.acies.cold_blood matches 1.. run return 0
scoreboard players set #t weapons.calc 150
scoreboard players operation #t weapons.calc *= @s weapons.node.acies.cold_blood
scoreboard players set #u weapons.calc 1000
scoreboard players operation #u weapons.calc -= #t weapons.calc
scoreboard players operation #mana_cost weapons.calc *= #u weapons.calc
scoreboard players operation #mana_cost weapons.calc /= #thousand weapons.calc
