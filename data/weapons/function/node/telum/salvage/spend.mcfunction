execute unless score @s weapons.node.telum.salvage matches 1.. run return 0
execute unless score @s weapons.attack matches 2 run return 0
execute unless score #cast_real weapons.calc matches 1 run return 0
execute if score #cast.number weapons.calc matches 68 run scoreboard players set @s weapons.cd.telum.ballista 0
execute if score #cast.number weapons.calc matches 69 run scoreboard players set @s weapons.cd.telum.blast_mine 0
execute if score #cast.number weapons.calc matches 68 run function weapons:node/telum/salvage/spent
execute if score #cast.number weapons.calc matches 69 run function weapons:node/telum/salvage/spent
