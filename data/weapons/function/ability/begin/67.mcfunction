scoreboard players set @s weapons.casting 67
scoreboard players set #cooldown weapons.calc 160
function weapons:ability/cooldown/start
scoreboard players operation @s weapons.cd.telum.explosive_arrow = #cooldown weapons.calc
scoreboard players set #cast.number weapons.calc 67
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/telum/explosive_arrow/start
