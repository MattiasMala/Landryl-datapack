scoreboard players add @s weapons.channel_t 1
scoreboard players add @s weapons.channel_gap 1
execute if score @s weapons.channel_tap matches 1.. run scoreboard players add @s weapons.channel_tap 1
execute if score @s weapons.channel matches 1 run return run function weapons:ability/channel/run/1
execute if score @s weapons.channel matches 2 run return run function weapons:ability/channel/run/2
execute if score @s weapons.channel matches 3 run return run function weapons:ability/channel/run/3
execute if score @s weapons.channel matches 4 run return run function weapons:ability/channel/run/4
execute if score @s weapons.channel matches 5 run return run function weapons:ability/channel/run/5
execute if score @s weapons.channel matches 6 run return run function weapons:ability/channel/run/6
execute if score @s weapons.channel matches 7 run return run function weapons:ability/channel/run/7
execute if score @s weapons.channel matches 8 run return run function weapons:ability/channel/run/8
