scoreboard players set #wet weapons.calc 0
execute if block ~ ~ ~ minecraft:water run scoreboard players set #wet weapons.calc 1
execute if entity @e[tag=weapons.puddle, distance=..1.2] run scoreboard players set #wet weapons.calc 1
