execute unless function weapons:terrain/crawl/1000 run return 0
scoreboard players add #crawl.step weapons.calc 1
execute at @s run function weapons:ability/gravis/fissure/here
execute if score #crawl.step weapons.calc < #crawl.most weapons.calc at @s run function weapons:ability/gravis/fissure/step
