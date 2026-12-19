scoreboard players set #look weapons.calc 80
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.pet] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.pack
scoreboard players set #go weapons.calc 0
execute if entity @e[tag=weapons.aim] if entity @e[tag=weapons.pack] run scoreboard players set #go weapons.calc 1
execute if score #go weapons.calc matches 1 run function weapons:ability/telum/kill_command/order
execute if score #go weapons.calc matches 0 run playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.4 1.6
execute if score #go weapons.calc matches 0 run function weapons:ability/refund
tag @e[tag=weapons.pack] remove weapons.pack
function weapons:ability/look/done
