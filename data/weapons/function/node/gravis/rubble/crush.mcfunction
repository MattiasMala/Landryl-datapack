execute unless score @s weapons.attack matches 5 run return 0
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.rubble_rock] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.rubble_mine
execute if entity @e[tag=weapons.rubble_mine, distance=..2.0] run function weapons:node/gravis/rubble/crash_hit
tag @e[tag=weapons.rubble_mine] remove weapons.rubble_mine
