# Health in the action bar, twice a second, unless a training dummy's numbers are shown
# (weapons.looking, set by weapons:combat/dummy/show).
execute if score @s weapons.looking matches 1.. run return run scoreboard players remove @s weapons.looking 1
execute store result score #t weapons.calc run time query gametime
scoreboard players operation #t weapons.calc %= #ten weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
title @s actionbar [{text: "❤ ", color: "red"}, {score: {name: "@s", objective: "weapons.hp"}, color: "white"}, {text: " / ", color: "dark_gray"}, {score: {name: "@s", objective: "weapons.max_hp"}, color: "gray"}]
