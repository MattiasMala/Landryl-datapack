scoreboard players set @s weapons.casting 6
scoreboard players set #cooldown weapons.calc 320
function weapons:ability/cooldown/start
scoreboard players operation @s weapons.cd.acies.fan_of_knives = #cooldown weapons.calc
scoreboard players set #cast.number weapons.calc 6
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/acies/fan_of_knives/start
