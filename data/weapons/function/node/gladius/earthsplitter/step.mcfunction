execute unless function weapons:terrain/crawl/1000 run return 0
scoreboard players add #crawl.step weapons.calc 1
execute at @s positioned ~-0.5 ~ ~-0.5 as @e[dx=0, dy=1, dz=0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] run tag @s add weapons.target
execute if score #crawl.step weapons.calc matches 3 at @s positioned ~ ~0.1 ~ run function weapons:node/gladius/earthsplitter/step/nested_execute_0
execute if score #crawl.step weapons.calc matches ..5 at @s run function weapons:node/gladius/earthsplitter/step
