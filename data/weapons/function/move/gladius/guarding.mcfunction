scoreboard players set @s weapons.guarding 2
execute unless predicate weapons:sneaking run return run function weapons:move/gladius/lower
execute unless score @s weapons.holding matches 1.. run function weapons:move/gladius/lower
