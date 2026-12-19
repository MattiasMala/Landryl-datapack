scoreboard players set #slam.n weapons.calc 2
scoreboard players set #slam.r weapons.calc 10
execute if function weapons:node/gravis/slam/claim run return 0
execute rotated ~ 0 positioned ~ ~0.9 ~ run function weapons:move/area/line_10
execute if score #slam.wide weapons.calc matches 1 rotated ~ 0 positioned ~ ~0.9 ~ run function weapons:move/area/line_15
scoreboard players set #s.factor weapons.calc 1400
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
function weapons:ability/efficiency
execute as @e[tag=weapons.struck] at @s run function weapons:ability/gravis/fissure/open/nested_execute_0
execute rotated ~ 0 positioned ^ ^0.08 ^1.5 run function weapons:ability/gravis/fissure/open/nested_execute_1
execute rotated ~ 0 positioned ^ ^0.08 ^3.5 run function weapons:ability/gravis/fissure/open/nested_execute_2
execute rotated ~ 0 positioned ^ ^0.08 ^5.5 run function weapons:ability/gravis/fissure/open/nested_execute_3
execute rotated ~ 0 positioned ^ ^0.08 ^7.5 run function weapons:ability/gravis/fissure/open/nested_execute_4
execute rotated ~ 0 positioned ^ ^0.08 ^9.5 run function weapons:ability/gravis/fissure/open/nested_execute_5
execute at @e[tag=weapons.struck] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/188
function weapons:impact/hit/32
playsound minecraft:block.anvil.land player @a ~ ~ ~ 0.5 0.6
execute rotated ~ 0 positioned ^ ^ ^5 run function weapons:node/gravis/slam
