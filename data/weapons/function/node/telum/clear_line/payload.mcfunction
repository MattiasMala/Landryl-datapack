scoreboard players set #p.clear weapons.calc 0
execute unless score @s weapons.node.telum.clear_line matches 1.. run return 0
execute unless score @s weapons.attack matches 2 run return 0
scoreboard players set #p.clear weapons.calc 1
