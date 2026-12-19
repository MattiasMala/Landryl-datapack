function weapons:ability/gladius/rising_cut/falling
scoreboard players remove @s weapons.a.aloft 1
execute if score @s weapons.a.aloft matches 1.. run scoreboard players set #marked weapons.calc 1
