function weapons:ability/focus/flame_wall/flicker
scoreboard players operation #t weapons.calc = @s weapons.a.burning
scoreboard players set #n weapons.calc 20
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 1 run return 0
scoreboard players operation #by weapons.calc = @s weapons.a.burning.by
tag @s add weapons.target
execute as @a if score @s weapons.pid = #by weapons.calc run function weapons:ability/focus/flame_wall/sear
tag @s remove weapons.target
