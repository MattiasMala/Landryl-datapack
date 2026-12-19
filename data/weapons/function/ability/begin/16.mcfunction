scoreboard players set @s weapons.casting 16
scoreboard players set #cooldown weapons.calc 120
function weapons:ability/cooldown/start
scoreboard players operation @s weapons.cd.focus.arcane_missiles = #cooldown weapons.calc
scoreboard players set @s weapons.a.mana_spent 0
scoreboard players set @s weapons.a.toll_spent 0
execute if score #cast_real weapons.calc matches 1 run function weapons:ability/mana/cost/16
execute if score #cast_real weapons.calc matches 1 run function weapons:ability/mana/spend
scoreboard players set #cast.number weapons.calc 16
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/focus/arcane_missiles/start
