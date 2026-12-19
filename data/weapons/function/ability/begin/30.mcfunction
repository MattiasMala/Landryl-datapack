scoreboard players set @s weapons.casting 30
scoreboard players set @s weapons.rc.gladius.divine_storm 20
scoreboard players set @s weapons.a.mana_spent 0
scoreboard players set @s weapons.a.toll_spent 0
execute if score #cast_real weapons.calc matches 1 run function weapons:ability/mana/cost/30
execute if score #cast_real weapons.calc matches 1 run function weapons:ability/mana/spend
scoreboard players set #cast.number weapons.calc 30
scoreboard players set #cast.ultimate weapons.calc 0
function weapons:ability/begun
function weapons:ability/gladius/divine_storm/start
