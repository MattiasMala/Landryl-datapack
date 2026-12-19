execute unless score #lum.heal weapons.calc matches 1.. run return 0
scoreboard players operation #heal weapons.calc *= #lum.heal weapons.calc
scoreboard players operation #heal weapons.calc /= #thousand weapons.calc
execute unless score #lum.spark weapons.calc matches 1 run return 0
execute if score @s weapons.pid = #lum.healer weapons.calc run return 0
tag @s add weapons.lum.healed
