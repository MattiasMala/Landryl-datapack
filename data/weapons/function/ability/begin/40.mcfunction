scoreboard players set @s weapons.casting 40
scoreboard players set #cooldown weapons.calc 160
function weapons:ability/cooldown/start
scoreboard players operation @s weapons.cd.gravis.bull_rush = #cooldown weapons.calc
scoreboard players set #cast.number weapons.calc 40
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/gravis/bull_rush/start
