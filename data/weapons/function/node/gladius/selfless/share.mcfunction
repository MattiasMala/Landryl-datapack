execute unless score @s weapons.attack matches 4 run return 0
execute if score #selfless.on weapons.calc matches 1 run return 0
execute unless score #heal weapons.calc matches 1.. run return 0
scoreboard players operation #selfless.heal weapons.calc = #heal weapons.calc
scoreboard players set #selfless.on weapons.calc 1
execute at @s run function weapons:node/gladius/selfless/allies
scoreboard players set #selfless.on weapons.calc 0
scoreboard players operation #heal weapons.calc = #selfless.heal weapons.calc
scoreboard players set #t weapons.calc 600
scoreboard players operation #heal weapons.calc *= #t weapons.calc
scoreboard players operation #heal weapons.calc /= #thousand weapons.calc
