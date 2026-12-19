execute facing entity @e[tag=weapons.sought, limit=1] eyes run tp @s ^ ^ ^1.4 ~ ~
execute at @s positioned ~ ~-1.2 ~ unless entity @e[tag=weapons.sought, distance=..1.8] run return 0
function weapons:ability/telum/hawk_strike/strike
