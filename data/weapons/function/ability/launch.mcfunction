function weapons:ability/launch/clear
scoreboard players set @s weapons.impulse 1
scoreboard players operation @s weapons.launch = #launch weapons.calc
