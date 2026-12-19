execute unless score @s weapons.busy matches 1.. run return run function weapons:ability/unqueue
scoreboard players remove @s weapons.cast_t 1
execute if score @s weapons.cast_t matches ..0 run scoreboard players set @s weapons.cast 0
