function weapons:ability/range
execute if score #range weapons.calc matches 100 run return 0
scoreboard players operation #p.life weapons.calc *= #range weapons.calc
scoreboard players operation #p.life weapons.calc /= #hundred weapons.calc
