scoreboard players set #seek weapons.calc 0
execute as @e[tag=weapons.stuck, limit=1] run function weapons:ability/telum/explosive_arrow/carrier
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.bomb] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.own
execute if score #seek weapons.calc matches 1.. as @e[tag=weapons.own] if score @s weapons.t.target = #seek weapons.calc run tag @s add weapons.same
execute if score #seek weapons.calc matches 0 run tag @e[tag=weapons.own, scores={weapons.t.target=0}, distance=..1.5, sort=nearest, limit=1] add weapons.same
tag @e[tag=weapons.own] remove weapons.own
execute if entity @e[tag=weapons.same] run return run function weapons:ability/telum/explosive_arrow/more
scoreboard players set #t.kind weapons.calc 47
scoreboard players set #t.life weapons.calc 30
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/47
