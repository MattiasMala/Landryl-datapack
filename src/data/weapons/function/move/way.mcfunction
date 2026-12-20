# As a mover (a player, an image of one): whether a body two blocks tall could go in a
# straight line from here to the marker tagged weapons.way.goal, at any height: half a block
# at a time along that line, with room for the body at every step (blocks that are a space:
# predicate weapons:free, an open gate or door too), up one block where stepped ground rises
# by a block that is not a barrier (#weapons:barrier: a fence, a closed fence gate, a wall, a
# pane, bars - the way never goes onto one, and it only steps up standing on ground), over
# any drop (a gap is crossed: the body is in the air). Entities
# are never in the way. The goal marker is taken; a marker tagged weapons.way.end is left
# where the way ends: at the goal when it was reached (then #way is 1), else at the last
# place with room for the body. #way.walked counts the half blocks walked. The caller runs
# weapons:move/way/done once the end is read.
# Room for the body at a spot: the feet and the head on the centre, and the head's width,
# ROOM to each side on x and on z. The width is at the head only: with the corners ROOM out,
# a line through a corner of a wall of full blocks built on the diagonal touches one of them
# for more than the half block between two samples, so no line slips through such a wall at a
# corner; at the feet a width would catch on the edge of every stair and slope the centre
# line already walks. A diagonal row one block high is not caught: the way may climb one
# block anyway. Diagonal fences, panes, bars and walls do not close in the game either (a
# player walks between two posts set corner to corner), so they need nothing.
ROOM = 0.2  # the width of the body at the head, to each side on x and on z
scoreboard players set #way weapons.calc 0
scoreboard players set #way.walked weapons.calc 0
# the longest way an ability may ask for: the aim of look() at the largest Spell Range
scoreboard players set #way.steps weapons.calc 64
execute unless entity @e[type=minecraft:marker, tag=weapons.way.goal] run return 0
summon minecraft:marker ~ ~ ~ {Tags: ["weapons.way.walker"]}
execute as @e[type=minecraft:marker, tag=weapons.way.walker, limit=1] at @s run function weapons:move/way/walk
tag @e[type=minecraft:marker, tag=weapons.way.walker] add weapons.way.end
tag @e[tag=weapons.way.end] remove weapons.way.walker
kill @e[type=minecraft:marker, tag=weapons.way.goal]

# as the walker, at its position: the goal is at hand once it is within half a block of it,
# in three dimensions; each step heads straight for it from where the walker is
function weapons:move/way/walk:
    execute if entity @e[type=minecraft:marker, tag=weapons.way.goal, distance=..0.501] run return run function weapons:move/way/reach
    execute if score #way.steps weapons.calc matches ..0 run return 0
    scoreboard players remove #way.steps weapons.calc 1
    execute facing entity @e[type=minecraft:marker, tag=weapons.way.goal, limit=1] feet run function weapons:move/way/step
    execute unless score #way.step weapons.calc matches 1 run return 0
    scoreboard players add #way.walked weapons.calc 1
    execute at @s run function weapons:move/way/walk

# as the walker with the goal at hand: reached only with room for the body at the goal
# itself; without it the way ends here, at the last place with room
function weapons:move/way/reach:
    execute at @e[type=minecraft:marker, tag=weapons.way.goal, limit=1] if function weapons:move/way/room run return run function weapons:move/way/reached

# 1 when a body has room at the position: its feet and its head on the centre, and the head's
# width ROOM to each side on x and on z, in blocks that are a space
function weapons:move/way/room:
    execute unless predicate weapons:free run return 0
    execute positioned ~ ~1 ~ unless predicate weapons:free run return 0
    execute positioned ~ROOM ~1 ~ROOM unless predicate weapons:free run return 0
    execute positioned ~ROOM ~1 ~-ROOM unless predicate weapons:free run return 0
    execute positioned ~-ROOM ~1 ~ROOM unless predicate weapons:free run return 0
    execute positioned ~-ROOM ~1 ~-ROOM unless predicate weapons:free run return 0
    return 1

function weapons:move/way/reached:
    scoreboard players set #way weapons.calc 1
    execute at @e[type=minecraft:marker, tag=weapons.way.goal, limit=1] run tp @s ~ ~ ~

# one step of a way, as the mover (the walker of a way, a dashing player), turned the way it
# goes (a walker straight at its goal, a dash level): half a block ahead along that line
# where there is room for the body. Where the step ahead has no room and what is in the way
# is not a barrier, stepped ground is climbed: standing on ground, with room over the head
# to rise, the way goes on at the step ahead one block higher when the body has room there.
# #way.step says whether the step was made.
function weapons:move/way/step:
    scoreboard players set #way.step weapons.calc 0
    execute positioned ^ ^ ^0.5 if function weapons:move/way/room run return run function weapons:move/way/ahead
    execute positioned ^ ^ ^0.5 if block ~ ~ ~ #weapons:barrier unless block ~ ~ ~ #weapons:openable[open=true] run return 0
    execute positioned ~ ~-1 ~ if predicate weapons:free run return 0
    execute positioned ~ ~2 ~ if predicate weapons:free positioned ~ ~-2 ~ positioned ^ ^ ^0.5 positioned ~ ~1 ~ if function weapons:move/way/room run return run function weapons:move/way/ahead

# as the mover, the context at the free spot of the step
function weapons:move/way/ahead:
    scoreboard players set #way.step weapons.calc 1
    tp @s ~ ~ ~

# the end of a way is read: nothing of it is left
function weapons:move/way/done:
    kill @e[type=minecraft:marker, tag=weapons.way.end]
