execute unless score @s weapons.attack matches 6 run return 0
execute if score @s weapons.a.rainmaker_given matches 1.. run return 0
scoreboard players set #rain.cast weapons.calc 0
execute if score #cast.number weapons.calc matches 55 run scoreboard players set #rain.cast weapons.calc 1
execute if score #cast.number weapons.calc matches 56 run scoreboard players set #rain.cast weapons.calc 1
execute if score #cast.number weapons.calc matches 57 run scoreboard players set #rain.cast weapons.calc 1
execute if score #cast.number weapons.calc matches 60 run scoreboard players set #rain.cast weapons.calc 1
execute unless score #rain.cast weapons.calc matches 1 run return 0
execute unless predicate weapons:node/hasta/rainmaker/raining run return 0
function weapons:node/hasta/rainmaker/more
