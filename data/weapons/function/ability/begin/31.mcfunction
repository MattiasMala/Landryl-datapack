scoreboard players set @s weapons.casting 31
scoreboard players set #cooldown weapons.calc 120
function weapons:ability/cooldown/start
scoreboard players operation @s weapons.cd.gladius.wind_slash = #cooldown weapons.calc
scoreboard players set @s weapons.a.mana_spent 0
scoreboard players set @s weapons.a.toll_spent 0
execute if score #cast_real weapons.calc matches 1 run function weapons:ability/mana/cost/31
execute if score #cast_real weapons.calc matches 1 run function weapons:ability/mana/spend
scoreboard players set #cast.number weapons.calc 31
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/gladius/wind_slash/start
