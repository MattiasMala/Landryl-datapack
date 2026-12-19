scoreboard players set @s weapons.casting 63
scoreboard players set #cooldown weapons.calc 320
function weapons:ability/cooldown/start
scoreboard players operation @s weapons.cd.telum.barrage = #cooldown weapons.calc
scoreboard players set #cast.number weapons.calc 63
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/telum/barrage/start
