scoreboard players add @s weapons.node.hasta.long_thrust 0
scoreboard players operation #level weapons.calc = @s weapons.node.hasta.long_thrust
scoreboard players set #near weapons.calc 0
execute if score @s weapons.node.hasta.hunter_s_eye matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.hasta.line_them_up matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.hasta.vault matches 1.. run scoreboard players add #near weapons.calc 1
scoreboard players set #state weapons.calc 0
execute if score #near weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #state weapons.calc matches 1 unless score #points weapons.calc matches 4.. run scoreboard players set #state weapons.calc 2
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 3
