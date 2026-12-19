scoreboard players set @s weapons.casting 5
scoreboard players set #cooldown weapons.calc 240
function weapons:ability/cooldown/start
scoreboard players operation @s weapons.cd.acies.riposte = #cooldown weapons.calc
scoreboard players set #cast.number weapons.calc 5
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/acies/riposte/start
