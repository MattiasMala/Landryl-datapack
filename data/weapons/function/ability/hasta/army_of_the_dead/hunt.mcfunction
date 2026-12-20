tag @s remove weapons.haunting
tag @s remove weapons.wound
tag @s remove weapons.lunging
scoreboard players operation #owner weapons.calc = @s weapons.t.owner
tag @s add weapons.hunting
execute as @e[type=minecraft:item_display, tag=weapons.shade, tag=!weapons.hunting] if score @s weapons.t.owner = #owner weapons.calc if score @s weapons.t.target matches 1.. run function weapons:ability/hasta/army_of_the_dead/taken
tag @s remove weapons.hunting
tag @e[distance=..16, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, tag=!weapons.haunted] add weapons.near
tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
tag @e[tag=weapons.near] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.near
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.near, sort=nearest, limit=1] add weapons.sought
tag @e[tag=weapons.near] remove weapons.near
execute unless entity @e[tag=weapons.sought] run function weapons:ability/hasta/army_of_the_dead/hunt/nested_execute_0
tag @e[tag=weapons.haunted] remove weapons.haunted
execute as @e[tag=weapons.sought] unless score @s weapons.eid matches 1.. run function weapons:move/new_eid
scoreboard players operation @s weapons.t.target = @e[tag=weapons.sought, limit=1] weapons.eid
