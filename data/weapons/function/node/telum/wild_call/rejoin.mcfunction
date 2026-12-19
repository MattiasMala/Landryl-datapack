execute at @s positioned ~ ~0.4 ~ run particle minecraft:smoke ~ ~ ~ 0.2 0.3 0.2 0.01 4
execute rotated ~ 0 positioned ^1 ^ ^-0.5 if block ~ ~ ~ #weapons:passable if block ~ ~1 ~ #weapons:passable run tp @s ~ ~ ~ ~ ~
execute unless entity @s[distance=..1.5] run tp @s ~ ~ ~ ~ ~
execute at @s positioned ~ ~0.4 ~ run particle minecraft:smoke ~ ~ ~ 0.2 0.3 0.2 0.01 4
