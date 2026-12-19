scoreboard players add @s weapons.node.gladius.eye_of_the_storm 0
scoreboard players operation #level weapons.calc = @s weapons.node.gladius.eye_of_the_storm
scoreboard players set #near weapons.calc 0
execute if score @s weapons.node.gladius.momentum matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.gladius.cushion_of_air matches 1.. run scoreboard players add #near weapons.calc 1
scoreboard players set #state weapons.calc 0
execute if score #near weapons.calc matches 2.. run scoreboard players set #state weapons.calc 1
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #state weapons.calc matches 1 unless score #points weapons.calc matches 5.. run scoreboard players set #state weapons.calc 2
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 3
