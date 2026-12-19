execute if score @s weapons.channel_key matches 4 run return 0
execute if score @s weapons.channel_t matches ..4 run return 0
execute if score @s weapons.channel_gap matches ..3 run return run function weapons:ability/channel/repeat
scoreboard players set @s weapons.channel_gap 0
execute unless score @s weapons.channel_held matches 1 run scoreboard players set @s weapons.channel_tap 1
