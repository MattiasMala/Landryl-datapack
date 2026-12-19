scoreboard players add @s weapons.charge 1
execute unless predicate weapons:airborne run return run function weapons:move/gladius/land
execute if score @s weapons.charge matches 100.. run function weapons:move/finish
