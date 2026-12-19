scoreboard players set #wall.here weapons.calc 0
execute if function weapons:node/acies/back_to_the_wall/wall run scoreboard players set #wall.here weapons.calc 1
execute if score #wall.here weapons.calc matches 1 unless score @s weapons.a.back_to_the_wall_on matches 1 run function weapons:node/acies/back_to_the_wall/brace
execute if score #wall.here weapons.calc matches 0 if score @s weapons.a.back_to_the_wall_on matches 1 run function weapons:node/acies/back_to_the_wall/loose
