execute unless score @s weapons.a.burning matches 12.. run return 0
scoreboard players operation #flame weapons.calc = @s weapons.a.burning
scoreboard players set #n weapons.calc 3
scoreboard players operation #t weapons.calc = #flame weapons.calc
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
scoreboard players operation #flame weapons.calc /= #n weapons.calc
scoreboard players set #n weapons.calc 16
scoreboard players operation #flame weapons.calc %= #n weapons.calc
scoreboard players set #flame.out weapons.calc 0
execute positioned ~0.25 ~ ~-0.5 if entity @s[dx=0, dy=0, dz=0] run scoreboard players set #flame.out weapons.calc 1
execute positioned ~0.4 ~ ~-0.5 if entity @s[dx=0, dy=0, dz=0] run scoreboard players set #flame.out weapons.calc 2
execute positioned ~0.6 ~ ~-0.5 if entity @s[dx=0, dy=0, dz=0] run scoreboard players set #flame.out weapons.calc 3
execute positioned ~0.85 ~ ~-0.5 if entity @s[dx=0, dy=0, dz=0] run scoreboard players set #flame.out weapons.calc 4
execute positioned ~1.2 ~ ~-0.5 if entity @s[dx=0, dy=0, dz=0] run scoreboard players set #flame.out weapons.calc 5
scoreboard players set #flame.up weapons.calc 0
execute positioned ~-0.5 ~0.4 ~-0.5 if entity @s[dx=0, dy=0, dz=0] run scoreboard players set #flame.up weapons.calc 1
execute positioned ~-0.5 ~0.8 ~-0.5 if entity @s[dx=0, dy=0, dz=0] run scoreboard players set #flame.up weapons.calc 2
execute positioned ~-0.5 ~1.2 ~-0.5 if entity @s[dx=0, dy=0, dz=0] run scoreboard players set #flame.up weapons.calc 3
execute positioned ~-0.5 ~1.6 ~-0.5 if entity @s[dx=0, dy=0, dz=0] run scoreboard players set #flame.up weapons.calc 4
execute positioned ~-0.5 ~2.0 ~-0.5 if entity @s[dx=0, dy=0, dz=0] run scoreboard players set #flame.up weapons.calc 5
execute positioned ~-0.5 ~2.5 ~-0.5 if entity @s[dx=0, dy=0, dz=0] run scoreboard players set #flame.up weapons.calc 6
execute positioned ~-0.5 ~3.0 ~-0.5 if entity @s[dx=0, dy=0, dz=0] run scoreboard players set #flame.up weapons.calc 7
execute if score #flame weapons.calc matches 0 rotated 0.0 0 run function weapons:ability/focus/flame_wall/flicker/side_0
execute if score #flame weapons.calc matches 1 rotated 137.5 0 run function weapons:ability/focus/flame_wall/flicker/side_1
execute if score #flame weapons.calc matches 2 rotated -85.0 0 run function weapons:ability/focus/flame_wall/flicker/side_2
execute if score #flame weapons.calc matches 3 rotated 52.5 0 run function weapons:ability/focus/flame_wall/flicker/side_3
execute if score #flame weapons.calc matches 4 rotated -170.0 0 run function weapons:ability/focus/flame_wall/flicker/side_4
execute if score #flame weapons.calc matches 5 rotated -32.5 0 run function weapons:ability/focus/flame_wall/flicker/side_0
execute if score #flame weapons.calc matches 6 rotated 105.0 0 run function weapons:ability/focus/flame_wall/flicker/side_1
execute if score #flame weapons.calc matches 7 rotated -117.5 0 run function weapons:ability/focus/flame_wall/flicker/side_2
execute if score #flame weapons.calc matches 8 rotated 20.0 0 run function weapons:ability/focus/flame_wall/flicker/side_3
execute if score #flame weapons.calc matches 9 rotated 157.5 0 run function weapons:ability/focus/flame_wall/flicker/side_4
execute if score #flame weapons.calc matches 10 rotated -65.0 0 run function weapons:ability/focus/flame_wall/flicker/side_0
execute if score #flame weapons.calc matches 11 rotated 72.5 0 run function weapons:ability/focus/flame_wall/flicker/side_1
execute if score #flame weapons.calc matches 12 rotated -150.0 0 run function weapons:ability/focus/flame_wall/flicker/side_2
execute if score #flame weapons.calc matches 13 rotated -12.5 0 run function weapons:ability/focus/flame_wall/flicker/side_3
execute if score #flame weapons.calc matches 14 rotated 125.0 0 run function weapons:ability/focus/flame_wall/flicker/side_4
execute if score #flame weapons.calc matches 15 rotated -97.5 0 run function weapons:ability/focus/flame_wall/flicker/side_0
