tag @s add weapons.wall_flame
execute if score #wall.fed weapons.calc matches 1 run scoreboard players operation @s weapons.t.life = #wall.left weapons.calc
execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 6
execute at @s run function weapons:terrain/ground
