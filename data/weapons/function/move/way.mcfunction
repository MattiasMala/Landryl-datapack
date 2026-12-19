scoreboard players set #way weapons.calc 0
scoreboard players set #way.walked weapons.calc 0
scoreboard players set #way.steps weapons.calc 64
execute unless entity @e[type=minecraft:marker, tag=weapons.way.goal] run return 0
summon minecraft:marker ~ ~ ~ {Tags: ["weapons.way.walker"]}
execute as @e[type=minecraft:marker, tag=weapons.way.walker, limit=1] at @s run function weapons:move/way/walk
tag @e[type=minecraft:marker, tag=weapons.way.walker] add weapons.way.end
tag @e[tag=weapons.way.end] remove weapons.way.walker
kill @e[type=minecraft:marker, tag=weapons.way.goal]
