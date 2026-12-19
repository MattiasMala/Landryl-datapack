execute unless score @s weapons.attack matches 3 run return 0
execute unless score @s weapons.node.acies.cold_blood matches 1.. run return 0
execute unless score #cast_real weapons.calc matches 1 run return 0
execute if score #cast.ultimate weapons.calc matches 1 run return 0
execute if score #cast.number weapons.calc matches 7 run scoreboard players set @s weapons.a.cold_blood_armed 0
execute if score #cast.number weapons.calc matches 8 run scoreboard players set @s weapons.a.cold_blood_armed 0
execute if score #cast.number weapons.calc matches 9 run scoreboard players set @s weapons.a.cold_blood_armed 0
