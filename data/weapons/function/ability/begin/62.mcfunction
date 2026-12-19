scoreboard players set @s weapons.casting 62
scoreboard players set #cooldown weapons.calc 240
function weapons:ability/cooldown/start
scoreboard players operation @s weapons.cd.telum.sniper_s_mark = #cooldown weapons.calc
scoreboard players set #cast.number weapons.calc 62
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/telum/sniper_s_mark/start
