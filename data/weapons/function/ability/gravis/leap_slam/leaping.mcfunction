scoreboard players set @s weapons.busy 2
scoreboard players add @s weapons.a.leap 1
function weapons:node/gravis/tremor/track
execute if score @s weapons.a.leap matches 3.. unless predicate weapons:airborne run return run function weapons:ability/gravis/leap_slam/land
execute if score @s weapons.a.leap matches 30.. run function weapons:ability/gravis/leap_slam/land
