execute unless score @s weapons.node.acies.one_by_one matches 1.. run return 0
execute unless score @s weapons.attack matches 3 run return 0
execute unless score #mana.ability weapons.calc matches 7 run return 0
scoreboard players set #mana_cost weapons.calc 0
