execute unless score @s weapons.node.gravis.tremor matches 1.. run return 0
execute unless score @s weapons.attack matches 5 run return 0
execute store result score #y weapons.calc run data get entity @s Pos[1] 1
scoreboard players operation #fall weapons.calc = @s weapons.a.tremor.peak
scoreboard players operation #fall weapons.calc -= #y weapons.calc
execute if score #fall weapons.calc matches ..1 run return 0
scoreboard players set #two weapons.calc 2
scoreboard players operation #fall weapons.calc /= #two weapons.calc
execute if score #fall weapons.calc matches 7.. run scoreboard players set #fall weapons.calc 6
execute if score #fall weapons.calc matches 1 run function weapons:node/gravis/tremor/wide/1
execute if score #fall weapons.calc matches 2 run function weapons:node/gravis/tremor/wide/2
execute if score #fall weapons.calc matches 3 run function weapons:node/gravis/tremor/wide/3
execute if score #fall weapons.calc matches 4 run function weapons:node/gravis/tremor/wide/4
execute if score #fall weapons.calc matches 5 run function weapons:node/gravis/tremor/wide/5
execute if score #fall weapons.calc matches 6 run function weapons:node/gravis/tremor/wide/6
