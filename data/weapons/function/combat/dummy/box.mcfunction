execute unless entity @e[type=minecraft:armor_stand, tag=weapons.dummy, distance=..2] run return run kill @s
execute at @e[type=minecraft:armor_stand, tag=weapons.dummy, distance=..2, sort=nearest, limit=1] run tp @s ~ ~ ~
execute if data entity @s interaction run function weapons:combat/dummy/click
