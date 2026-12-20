function weapons:ability/efficiency
scoreboard players remove #boost weapons.calc 1000
scoreboard players operation #boost weapons.calc *= #efficiency weapons.calc
scoreboard players operation #boost weapons.calc /= #hundred weapons.calc
scoreboard players add #boost weapons.calc 1000
execute if score #boost weapons.calc matches ..99 run scoreboard players set #boost weapons.calc 100
