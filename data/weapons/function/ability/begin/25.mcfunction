scoreboard players set @s weapons.casting 25
scoreboard players set #cooldown weapons.calc 160
function weapons:ability/cooldown/start
scoreboard players operation @s weapons.cd.gladius.mortal_strike = #cooldown weapons.calc
scoreboard players set #cast.number weapons.calc 25
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/gladius/mortal_strike/start
