execute if entity @e[type=minecraft:marker, tag=weapons.way.goal, distance=..0.501] run return run function weapons:move/way/reach
execute if score #way.steps weapons.calc matches ..0 run return 0
scoreboard players remove #way.steps weapons.calc 1
execute facing entity @e[type=minecraft:marker, tag=weapons.way.goal, limit=1] feet run function weapons:move/way/step
execute unless score #way.step weapons.calc matches 1 run return 0
scoreboard players add #way.walked weapons.calc 1
execute at @s run function weapons:move/way/walk
