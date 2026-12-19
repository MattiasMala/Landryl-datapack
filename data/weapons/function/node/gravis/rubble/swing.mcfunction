execute unless score @s weapons.attack matches 5 run return 0
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.rubble_rock] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.rubble_mine
execute as @e[tag=weapons.rubble_mine, distance=..3.5] run tag @s add weapons.rubble_broken
tag @e[tag=weapons.rubble_mine] remove weapons.rubble_mine
execute at @e[tag=weapons.rubble_broken] run function weapons:node/gravis/rubble/shatter
execute as @e[tag=weapons.rubble_broken] run function weapons:ability/thing/remove
