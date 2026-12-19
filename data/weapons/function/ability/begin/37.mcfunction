scoreboard players set @s weapons.casting 37
scoreboard players set #cooldown weapons.calc 160
function weapons:ability/cooldown/start
scoreboard players operation @s weapons.cd.gravis.leap_slam = #cooldown weapons.calc
scoreboard players set #cast.number weapons.calc 37
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/gravis/leap_slam/start
