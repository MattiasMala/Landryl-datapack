scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.barrage] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.own
execute as @e[tag=weapons.own] run function weapons:ability/thing/remove
scoreboard players set #look weapons.calc 80
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
execute if entity @e[tag=weapons.aim] at @e[type=minecraft:marker, tag=weapons.point, limit=1] positioned ~ ~0.9 ~ run function weapons:ability/telum/barrage/start/nested_execute_0
execute unless entity @e[tag=weapons.aim] at @e[type=minecraft:marker, tag=weapons.point, limit=1] run function weapons:ability/telum/barrage/start/nested_execute_1
function weapons:ability/look/done
function weapons:move/defaults
scoreboard players set #cool weapons.calc 0
function weapons:move/start/telum_barrage
