execute unless score #look.through weapons.calc matches 1 positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0, dy=0, dz=0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, sort=nearest, limit=1] unless entity @s[type=minecraft:armor_stand, tag=!weapons.dummy] run tag @s add weapons.aim
execute if entity @e[tag=weapons.aim] run return run function weapons:ability/look/found
execute if score #look weapons.calc matches ..0 run return run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.point"]}
scoreboard players remove #look weapons.calc 1
execute positioned ^ ^ ^0.5 unless predicate weapons:free run return run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.point"]}
execute positioned ^ ^ ^0.5 run function weapons:ability/look/step
