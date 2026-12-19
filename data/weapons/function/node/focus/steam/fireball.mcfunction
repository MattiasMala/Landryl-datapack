scoreboard players set #steam weapons.calc 0
execute if block ~ ~ ~ minecraft:water run scoreboard players set #steam weapons.calc 1
execute positioned ^ ^ ^0.75 if block ~ ~ ~ minecraft:water run scoreboard players set #steam weapons.calc 1
execute if block ~ ~-1 ~ minecraft:water run scoreboard players set #steam weapons.calc 1
execute unless score #steam weapons.calc matches 1 run return 0
execute as @a[tag=weapons.owner, limit=1] run function weapons:node/focus/steam/raise
