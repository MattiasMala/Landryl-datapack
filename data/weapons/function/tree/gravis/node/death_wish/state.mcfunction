scoreboard players add @s weapons.node.gravis.death_wish 0
scoreboard players operation #level weapons.calc = @s weapons.node.gravis.death_wish
scoreboard players set #near weapons.calc 0
execute if score @s weapons.node.gravis.backswing matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.gravis.brutality matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.gravis.thick_hide matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.gravis.intimidating_cry matches 1.. run scoreboard players add #near weapons.calc 1
scoreboard players set #state weapons.calc 0
execute if score #near weapons.calc matches 3.. run scoreboard players set #state weapons.calc 1
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #state weapons.calc matches 1 unless score #points weapons.calc matches 5.. run scoreboard players set #state weapons.calc 2
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 3
