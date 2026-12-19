scoreboard players add @s weapons.node.gladius.wind_slash 0
scoreboard players operation #level weapons.calc = @s weapons.node.gladius.wind_slash
scoreboard players set #near weapons.calc 0
execute if score @s weapons.node.gladius.hundred_cuts matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.gladius.gale_edge matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.gladius.deflecting_wind matches 1.. run scoreboard players add #near weapons.calc 1
scoreboard players set #state weapons.calc 0
execute if score #near weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #state weapons.calc matches 1 unless score #points weapons.calc matches 4.. run scoreboard players set #state weapons.calc 2
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 3
