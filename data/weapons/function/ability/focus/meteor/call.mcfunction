scoreboard players set #look weapons.calc 60
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
scoreboard players set #drop weapons.calc 32
execute as @e[tag=weapons.point, limit=1] at @s run function weapons:terrain/ground
execute at @e[tag=weapons.point, limit=1] run function weapons:ability/focus/meteor/call/nested_execute_0
function weapons:ability/look/done
playsound minecraft:entity.blaze.shoot player @a ~ ~ ~ 1 0.5
