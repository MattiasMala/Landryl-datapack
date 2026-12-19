function weapons:node/gladius/collision/watch
scoreboard players remove @s weapons.a.collision_watch 1
execute if score @s weapons.a.collision_watch matches 1.. run scoreboard players set #marked weapons.calc 1
