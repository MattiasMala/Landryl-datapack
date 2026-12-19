execute as @e[type=#minecraft:impact_projectiles, distance=..3] unless function weapons:ability/focus/sanctuary/friendly at @s run function weapons:ability/focus/sanctuary/stopped
particle minecraft:dust{color: [0.949d, 0.831d, 0.416d], scale: 1.0d} ~ ~0.4 ~ 1.6 0.2 1.6 0 1 force
particle minecraft:dust{color: [0.949d, 0.831d, 0.416d], scale: 1.0d} ~ ~2.5 ~ 1.8 1.0 1.8 0 3 force
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 20
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
execute as @a[tag=weapons.master, limit=1] run function weapons:ability/focus/sanctuary/mend
