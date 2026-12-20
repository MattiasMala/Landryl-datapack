function weapons:ability/range
scoreboard players operation #p.reach weapons.calc = #range weapons.calc
execute if score #range weapons.calc matches 100 run return 0
scoreboard players operation #p.life weapons.calc *= #range weapons.calc
scoreboard players operation #p.life weapons.calc /= #hundred weapons.calc
