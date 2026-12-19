# As a player: #dash half blocks forward, one at a time, each one the step of a way
# (weapons:move/way/step): through room for the feet and the head, up one block where the
# ground rises (a dash climbs a step as a sprinting player does), never onto a fence or
# another barrier. The first step without room ends the dash.
execute if score #dash weapons.calc matches ..0 run return run function weapons:move/display/moved
scoreboard players remove #dash weapons.calc 1
execute at @s rotated ~ 0 run function weapons:move/way/step
execute unless score #way.step weapons.calc matches 1 run return run function weapons:move/display/moved
function weapons:move/dash
