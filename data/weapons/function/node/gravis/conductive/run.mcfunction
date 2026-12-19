scoreboard players set #conduct.wet weapons.calc 0
execute as @e[tag=weapons.clapped] at @s if block ~ ~ ~ minecraft:water run scoreboard players set #conduct.wet weapons.calc 1
execute if score #conduct.wet weapons.calc matches 1 run function weapons:node/gravis/conductive/flood
execute if predicate weapons:node/raining run function weapons:node/gravis/conductive/again
