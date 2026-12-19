scoreboard players set @s weapons.casting 23
execute if score #cast_real weapons.calc matches 1 run scoreboard players set @s weapons.super 0
scoreboard players set #cast.number weapons.calc 23
scoreboard players set #cast.ultimate weapons.calc 1
function weapons:ability/begun
function weapons:ability/focus/arcane_surge/start
