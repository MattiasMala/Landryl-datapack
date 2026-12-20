execute unless function weapons:terrain/crawl/1000 run return 0
scoreboard players add #i.step weapons.calc 1
execute if score #i.pick weapons.calc matches 0 at @s run function weapons:impact/trench/12/0
execute if score #i.pick weapons.calc matches 1 at @s run function weapons:impact/trench/12/1
execute if score #i.pick weapons.calc matches 2 at @s run function weapons:impact/trench/12/2
execute if score #i.step weapons.calc matches ..11 at @s run function weapons:impact/trench/12/walk
