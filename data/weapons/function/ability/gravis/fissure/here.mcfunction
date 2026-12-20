execute positioned ~-0.5 ~ ~-0.5 as @e[dx=0, dy=1, dz=0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] run tag @s add weapons.target
scoreboard players operation #t weapons.calc = #crawl.step weapons.calc
scoreboard players set #n weapons.calc 2
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute if score #t weapons.calc matches 1 positioned ~ ~0.08 ~ run function weapons:ability/gravis/fissure/here/nested_execute_0
execute if score #crawl.step weapons.calc matches 5 as @a[tag=weapons.splitting, limit=1] run function weapons:node/gravis/slam
