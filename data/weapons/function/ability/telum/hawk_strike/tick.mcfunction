execute if score @s weapons.t.b matches 1 run function weapons:ability/telum/hawk_strike/called
execute unless entity @e[tag=weapons.sought] run function weapons:ability/telum/hawk_strike/tick/nested_execute_0
execute unless entity @e[tag=weapons.sought] run return run function weapons:ability/telum/hawk_strike/leave
execute if score @s weapons.t.a matches 1 run function weapons:ability/telum/hawk_strike/circle
execute if score @s weapons.t.a matches 0 run function weapons:ability/telum/hawk_strike/dive
tag @e[tag=weapons.sought] remove weapons.sought
