scoreboard players set @s weapons.mana_short.1 0
scoreboard players set @s weapons.mana_short.2 0
scoreboard players set @s weapons.mana_short.3 0
execute if score @s weapons.attack matches 3 run return run function weapons:ability/mana/short/acies
execute if score @s weapons.attack matches 4 run return run function weapons:ability/mana/short/gladius
execute if score @s weapons.attack matches 5 run return run function weapons:ability/mana/short/gravis
execute if score @s weapons.attack matches 6 run return run function weapons:ability/mana/short/hasta
execute if score @s weapons.attack matches 1 run return run function weapons:ability/mana/short/focus
