# As a player with a move in progress (weapons.move), every tick, at their position:
# finds the display of the player (or makes it), runs the tick of the move
# (weapons:move/run/<move>: the pose of the display, the functions of the move), then puts the
# display at the player's eyes, turned by the aim the move asked for (weapons:tmp lead).
function weapons:move/display/find
scoreboard players set #began weapons.calc 0
scoreboard players set #detached weapons.calc 0
data modify storage weapons:tmp lead set value {x: 0.0d, y: 0.0d, z: 0.0d, yaw: 0.0f, pitch: 0.0f}
function weapons:move/dispatch
# the move started another one: the first tick of the new one comes at once
execute if score #began weapons.calc matches 1 run function weapons:move/again
execute if score #began weapons.calc matches 1 run function weapons:move/again
# a move can keep the display away from the player (a thrown weapon): #detached. The player is
# looked up again: the move may have teleported or turned them this tick
execute if score #detached weapons.calc matches 0 at @s run function weapons:move/display/follow
scoreboard players add @s weapons.move_t 1
tag @e[type=minecraft:item_display, tag=weapons.mine] remove weapons.mine
