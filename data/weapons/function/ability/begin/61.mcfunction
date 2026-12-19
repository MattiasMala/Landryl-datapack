scoreboard players set @s weapons.casting 61
scoreboard players set #cooldown weapons.calc 160
function weapons:ability/cooldown/start
scoreboard players operation @s weapons.cd.telum.piercing_shot = #cooldown weapons.calc
scoreboard players set #cast.number weapons.calc 61
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/telum/piercing_shot/start
