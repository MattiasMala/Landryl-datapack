scoreboard players operation #angle weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 3
scoreboard players operation #angle weapons.calc *= #n weapons.calc
scoreboard players operation #place weapons.calc = @s weapons.t.a
scoreboard players set #n weapons.calc 60
scoreboard players operation #place weapons.calc *= #n weapons.calc
scoreboard players operation #angle weapons.calc += #place weapons.calc
scoreboard players set #n weapons.calc 360
scoreboard players operation #angle weapons.calc %= #n weapons.calc
execute store result entity @s Rotation[0] float 1 run scoreboard players get #angle weapons.calc
scoreboard players operation #beat weapons.calc = @s weapons.t.age
scoreboard players add #beat weapons.calc 20
scoreboard players operation #lag weapons.calc = @s weapons.t.a
scoreboard players set #n weapons.calc 3
scoreboard players operation #lag weapons.calc *= #n weapons.calc
scoreboard players operation #beat weapons.calc -= #lag weapons.calc
scoreboard players set #n weapons.calc 20
scoreboard players operation #beat weapons.calc %= #n weapons.calc
execute if score #beat weapons.calc matches 15 run function weapons:ability/hasta/army_of_the_dead/draw_back
execute if score #beat weapons.calc matches 4 if entity @s[tag=weapons.lunging] run function weapons:ability/hasta/army_of_the_dead/back
execute if score #beat weapons.calc matches 0 if entity @s[tag=weapons.wound] run function weapons:ability/hasta/army_of_the_dead/claw
execute if entity @s[tag=weapons.lunging] at @e[tag=weapons.sought, limit=1] rotated as @s rotated ~ 0 positioned ^ ^0.3 ^-0.9 run tp @s ~ ~ ~
execute if entity @s[tag=!weapons.lunging] at @e[tag=weapons.sought, limit=1] rotated as @s rotated ~ 0 positioned ^ ^0.3 ^-1.7 run tp @s ~ ~ ~
