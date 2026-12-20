scoreboard players set #slam.n weapons.calc 2
scoreboard players set #slam.r weapons.calc 10
execute if function weapons:node/gravis/slam/claim run return 0
scoreboard players set #crawl.most weapons.calc 10
execute if score #slam.wide weapons.calc matches 1 run scoreboard players set #crawl.most weapons.calc 15
tag @s add weapons.splitting
execute rotated ~ 0 summon minecraft:marker run function weapons:ability/gravis/fissure/line
tag @s remove weapons.splitting
tag @e[type=minecraft:armor_stand, tag=weapons.target, tag=!weapons.dummy] remove weapons.target
scoreboard players set #s.factor weapons.calc 1400
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
function weapons:ability/efficiency
execute as @e[tag=weapons.struck] at @s run function weapons:ability/gravis/fissure/open/nested_execute_0
execute at @e[tag=weapons.struck] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/191
playsound minecraft:block.anvil.land player @a ~ ~ ~ 0.5 0.6
