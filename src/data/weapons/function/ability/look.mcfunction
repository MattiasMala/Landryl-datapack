# As a player, at their position: follows their view for #look half blocks at most (module
# weapons:abilities look). The first enemy on it gets the tag weapons.aim; a companion of a
# player (weapons.companion) never stops it: the view goes past it as if it were not there.
# A marker tagged
# weapons.point is left at that enemy (at its feet) or, without one, where the view stops: at
# the last point before a solid block, or at the end of the range. With #look.through at 1
# the view goes through the enemies. The caller reads them, then runs weapons:ability/look/done.
function weapons:ability/look/done
execute anchored eyes positioned ^ ^ ^ run function weapons:ability/look/step

function weapons:ability/look/step:
    execute unless score #look.through weapons.calc matches 1 positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0, dy=0, dz=0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, sort=nearest, limit=1] unless entity @s[type=minecraft:armor_stand, tag=!weapons.dummy] run tag @s add weapons.aim
    execute if entity @e[tag=weapons.aim] run return run function weapons:ability/look/found
    execute if score #look weapons.calc matches ..0 run return run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.point"]}
    scoreboard players remove #look weapons.calc 1
    execute unless block ^ ^ ^0.5 #weapons:passable run return run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.point"]}
    execute positioned ^ ^ ^0.5 run function weapons:ability/look/step

function weapons:ability/look/found:
    execute at @e[tag=weapons.aim, limit=1] run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.point"]}

# The point goes down to the ground under it (6 blocks at most), for what is laid on the ground.
function weapons:ability/look/ground:
    scoreboard players set #drop weapons.calc 12
    execute as @e[type=minecraft:marker, tag=weapons.point, limit=1] at @s run function weapons:ability/look/drop

function weapons:ability/look/drop:
    execute unless block ~ ~-0.5 ~ #weapons:passable align y run return run tp @s ~ ~ ~
    scoreboard players remove #drop weapons.calc 1
    execute if score #drop weapons.calc matches ..0 run return 0
    tp @s ~ ~-0.5 ~
    execute at @s run function weapons:ability/look/drop

function weapons:ability/look/done:
    tag @e[tag=weapons.aim] remove weapons.aim
    kill @e[type=minecraft:marker, tag=weapons.point]
