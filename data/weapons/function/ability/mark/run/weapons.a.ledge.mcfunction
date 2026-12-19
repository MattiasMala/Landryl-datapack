function weapons:node/hasta/reach_advantage/fall
scoreboard players remove @s weapons.a.ledge 1
execute if score @s weapons.a.ledge matches 1.. run scoreboard players set #marked weapons.calc 1
