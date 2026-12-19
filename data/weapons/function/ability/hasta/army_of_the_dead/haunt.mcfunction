execute if score @s weapons.t.age >= @s weapons.t.life run function weapons:node/hasta/unhallowed_ground/fade
particle minecraft:soul_fire_flame ~ ~0.9 ~ 0.15 0.3 0.15 0.01 1
function weapons:ability/hasta/army_of_the_dead/hover
scoreboard players operation #seek weapons.calc = @s weapons.t.target
execute as @e[distance=..16, type=!#weapons:not_target, type=!player] if score @s weapons.eid = #seek weapons.calc run tag @s add weapons.sought
execute unless entity @e[tag=weapons.sought] run function weapons:ability/hasta/army_of_the_dead/hunt
execute unless entity @e[tag=weapons.sought] run return 0
execute if entity @s[tag=!weapons.haunting] if entity @e[tag=weapons.sought, distance=..3.5] run function weapons:ability/hasta/army_of_the_dead/arrive
execute if entity @s[tag=!weapons.haunting] facing entity @e[tag=weapons.sought, limit=1] eyes run tp @s ^ ^ ^0.45 ~ ~
execute if entity @s[tag=weapons.haunting] run function weapons:ability/hasta/army_of_the_dead/circle
tag @e[tag=weapons.sought] remove weapons.sought
