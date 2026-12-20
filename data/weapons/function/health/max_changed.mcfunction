execute if score @s weapons.max_seen matches 1.. run function weapons:health/max_changed/share
scoreboard players operation @s weapons.max_seen = @s weapons.max_hp
