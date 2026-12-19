scoreboard players set @s weapons.casting 32
scoreboard players set #cooldown weapons.calc 240
function weapons:ability/cooldown/start
scoreboard players operation @s weapons.cd.gladius.dash_strike = #cooldown weapons.calc
scoreboard players set #cast.number weapons.calc 32
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/gladius/dash_strike/start
