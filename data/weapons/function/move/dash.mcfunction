execute if score #dash weapons.calc matches ..0 run return run function weapons:move/display/moved
scoreboard players remove #dash weapons.calc 1
execute at @s rotated ~ 0 run function weapons:move/way/step
execute unless score #way.step weapons.calc matches 1 run return run function weapons:move/display/moved
function weapons:move/dash
