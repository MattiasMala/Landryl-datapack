scoreboard players set #pace weapons.calc 1000
execute if score @s weapons.speed_tier matches 0 run scoreboard players set #pace weapons.calc 256
execute if score @s weapons.speed_tier matches 1 run scoreboard players set #pace weapons.calc 416
execute if score @s weapons.speed_tier matches 2 run scoreboard players set #pace weapons.calc 769
execute if score @s weapons.speed_tier matches 3 run scoreboard players set #pace weapons.calc 1000
execute if score @s weapons.speed_tier matches 4 run scoreboard players set #pace weapons.calc 1250
execute if score @s weapons.speed_tier matches 5 run scoreboard players set #pace weapons.calc 1666
execute if score @s weapons.speed_tier matches 6 run scoreboard players set #pace weapons.calc 2000
execute if score #pace weapons.calc matches 1000 run return 0
scoreboard players operation #total weapons.calc *= #pace weapons.calc
scoreboard players operation #total weapons.calc /= #thousand weapons.calc
scoreboard players operation #hit.earth weapons.calc *= #pace weapons.calc
scoreboard players operation #hit.earth weapons.calc /= #thousand weapons.calc
scoreboard players operation #hit.thunder weapons.calc *= #pace weapons.calc
scoreboard players operation #hit.thunder weapons.calc /= #thousand weapons.calc
scoreboard players operation #hit.water weapons.calc *= #pace weapons.calc
scoreboard players operation #hit.water weapons.calc /= #thousand weapons.calc
scoreboard players operation #hit.fire weapons.calc *= #pace weapons.calc
scoreboard players operation #hit.fire weapons.calc /= #thousand weapons.calc
scoreboard players operation #hit.air weapons.calc *= #pace weapons.calc
scoreboard players operation #hit.air weapons.calc /= #thousand weapons.calc
scoreboard players operation #hit.light weapons.calc *= #pace weapons.calc
scoreboard players operation #hit.light weapons.calc /= #thousand weapons.calc
scoreboard players operation #hit.darkness weapons.calc *= #pace weapons.calc
scoreboard players operation #hit.darkness weapons.calc /= #thousand weapons.calc
scoreboard players operation #hit.elemental weapons.calc *= #pace weapons.calc
scoreboard players operation #hit.elemental weapons.calc /= #thousand weapons.calc
