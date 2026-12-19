scoreboard players set @s weapons.casting 29
scoreboard players set #cooldown weapons.calc 180
function weapons:ability/cooldown/start
scoreboard players operation @s weapons.cd.gladius.consecration = #cooldown weapons.calc
scoreboard players set @s weapons.a.mana_spent 0
scoreboard players set @s weapons.a.toll_spent 0
execute if score #cast_real weapons.calc matches 1 run function weapons:ability/mana/cost/29
execute if score #cast_real weapons.calc matches 1 run function weapons:ability/mana/spend
scoreboard players set #cast.number weapons.calc 29
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/gladius/consecration/start
