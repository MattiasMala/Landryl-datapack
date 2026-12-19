scoreboard players set @a weapons.a.rainmaker_given 0
execute as @a if score @s weapons.node.hasta.rainmaker matches 1.. if score @s weapons.attack matches 6 at @s if predicate weapons:node/hasta/rainmaker/raining run function weapons:node/hasta/rainmaker/rain
