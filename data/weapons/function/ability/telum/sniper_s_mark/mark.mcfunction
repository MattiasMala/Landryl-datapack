scoreboard players set #look weapons.calc 80
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
execute unless entity @e[tag=weapons.aim] run return run function weapons:ability/telum/sniper_s_mark/none
scoreboard players set @e[tag=weapons.aim] weapons.a.sniped 200
scoreboard players operation @e[tag=weapons.aim] weapons.a.sniped.by = @s weapons.pid
tag @e[tag=weapons.aim] add weapons.marked
execute as @e[tag=weapons.aim, limit=1] at @s run function weapons:ability/telum/sniper_s_mark/mark/nested_execute_0
function weapons:ability/look/done
playsound minecraft:block.note_block.bell player @s ~ ~ ~ 0.8 1.6
