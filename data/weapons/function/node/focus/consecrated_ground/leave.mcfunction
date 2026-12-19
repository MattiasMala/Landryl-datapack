execute unless score @s weapons.node.focus.consecrated_ground matches 1.. run return 0
execute unless score @s weapons.attack matches 1 run return 0
scoreboard players operation #lum.me weapons.calc = @s weapons.pid
scoreboard players set #lum.fresh weapons.calc 0
execute as @e[tag=weapons.lum.ground, distance=..2.0] if score @s weapons.t.owner = #lum.me weapons.calc run function weapons:node/focus/consecrated_ground/refresh
execute if score #lum.fresh weapons.calc matches 1 run return 0
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.lum.ground] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.counted
execute store result score #count weapons.calc if entity @e[tag=weapons.counted]
scoreboard players set #most weapons.calc -1
execute as @e[tag=weapons.counted] run scoreboard players operation #most weapons.calc > @s weapons.t.age
execute if score #count weapons.calc matches 4.. as @e[tag=weapons.counted] if score @s weapons.t.age = #most weapons.calc run tag @s add weapons.oldest
execute as @e[tag=weapons.oldest, limit=1] run function weapons:ability/thing/remove
tag @e[tag=weapons.oldest] remove weapons.oldest
tag @e[tag=weapons.counted] remove weapons.counted
scoreboard players set #t.kind weapons.calc 20
scoreboard players set #t.life weapons.calc 100
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/20
