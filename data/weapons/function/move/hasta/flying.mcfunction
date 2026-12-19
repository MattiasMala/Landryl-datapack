scoreboard players set #detached weapons.calc 1
execute as @e[type=minecraft:marker, tag=weapons.thrown] if score @s weapons.p.owner = #me weapons.calc run tag @s add weapons.flying
execute unless entity @e[type=minecraft:marker, tag=weapons.flying, limit=1] run return run function weapons:move/hasta/back
execute at @e[type=minecraft:marker, tag=weapons.flying, limit=1] run tp @e[type=minecraft:item_display, tag=weapons.mine, limit=1] ^ ^ ^2.0 ~ ~
tag @e[type=minecraft:marker, tag=weapons.flying] remove weapons.flying
