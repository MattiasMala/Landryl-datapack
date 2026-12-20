tag @e[type=#minecraft:impact_projectiles, distance=..6.0] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..3] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/focus/sanctuary/tick/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.stopping
tag @e[tag=weapons.ranged] remove weapons.ranged
execute as @e[tag=weapons.stopping] unless function weapons:ability/focus/sanctuary/friendly at @s run function weapons:ability/focus/sanctuary/stopped
tag @e[tag=weapons.stopping] remove weapons.stopping
particle minecraft:dust{color: [0.949d, 0.831d, 0.416d], scale: 1.0d} ~ ~0.4 ~ 1.6 0.2 1.6 0 1 force
particle minecraft:dust{color: [0.949d, 0.831d, 0.416d], scale: 1.0d} ~ ~2.5 ~ 1.8 1.0 1.8 0 3 force
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 20
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
execute as @a[tag=weapons.master, limit=1] run function weapons:ability/focus/sanctuary/mend
