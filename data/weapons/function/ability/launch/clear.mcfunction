data modify storage weapons:tmp launch set value {}
execute store result storage weapons:tmp launch.x double 0.0001 run data get entity @s Pos[0] 10000
execute store result score #y weapons.calc run data get entity @s Pos[1] 10000
scoreboard players add #y weapons.calc 1
execute store result storage weapons:tmp launch.y double 0.0001 run scoreboard players get #y weapons.calc
execute store result storage weapons:tmp launch.z double 0.0001 run data get entity @s Pos[2] 10000
function weapons:ability/launch/still with storage weapons:tmp launch
