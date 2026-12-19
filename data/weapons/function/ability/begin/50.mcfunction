scoreboard players set @s weapons.casting 50
scoreboard players set #cooldown weapons.calc 240
function weapons:ability/cooldown/start
scoreboard players operation @s weapons.cd.hasta.wildfire_trap = #cooldown weapons.calc
scoreboard players set #cast.number weapons.calc 50
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/hasta/wildfire_trap/start
