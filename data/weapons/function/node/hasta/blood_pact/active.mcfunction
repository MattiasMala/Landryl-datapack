scoreboard players set #blood_pact weapons.calc 0
execute unless score @s weapons.node.hasta.blood_pact matches 1.. run return 0
execute if score @s weapons.attack matches 6 run scoreboard players set #blood_pact weapons.calc 1
