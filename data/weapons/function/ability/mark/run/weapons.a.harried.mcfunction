execute if score @s weapons.a.harried matches 1 run function weapons:ability/telum/hawk_strike/unharried
scoreboard players remove @s weapons.a.harried 1
execute if score @s weapons.a.harried matches 1.. run scoreboard players set #marked weapons.calc 1
