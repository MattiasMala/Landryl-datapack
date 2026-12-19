scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.pet] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.pack
function weapons:node/telum/wild_call/muster
scoreboard players set #leap weapons.calc 1
tag @s add weapons.master
execute as @e[tag=weapons.pack] at @e[tag=weapons.prey, limit=1] run function weapons:ability/telum/kill_command/leap
tag @s remove weapons.master
tag @e[tag=weapons.pack] remove weapons.pack
