execute unless score @s weapons.node.gravis.rubble matches 1.. run return 0
execute unless score @s weapons.attack matches 5 run return 0
scoreboard players operation #mark.by weapons.calc = @s weapons.pid
scoreboard players set #rubble.go weapons.calc 1
