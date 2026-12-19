execute unless block ~ ~-0.5 ~ #weapons:passable align y run return run tp @s ~ ~ ~
scoreboard players remove #drop weapons.calc 1
execute if score #drop weapons.calc matches ..0 run return 0
tp @s ~ ~-0.5 ~
execute at @s run function weapons:ability/look/drop
