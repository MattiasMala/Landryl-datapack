scoreboard players add @s weapons.node.telum.eagle_eye 0
scoreboard players operation #level weapons.calc = @s weapons.node.telum.eagle_eye
scoreboard players set #near weapons.calc 0
execute if score @s weapons.node.telum.full_draw matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.telum.high_ground matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.telum.double_nock matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.telum.clear_line matches 1.. run scoreboard players add #near weapons.calc 1
scoreboard players set #state weapons.calc 0
execute if score #near weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #state weapons.calc matches 1 unless score #points weapons.calc matches 1.. run scoreboard players set #state weapons.calc 2
execute if score #level weapons.calc matches 3.. run scoreboard players set #state weapons.calc 3
