function weapons:ability/range
execute if score #range weapons.calc matches 100 run return 0
scoreboard players operation #look weapons.calc *= #range weapons.calc
scoreboard players operation #look weapons.calc /= #hundred weapons.calc
