scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.ballista] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.counted
execute store result score #count weapons.calc if entity @e[tag=weapons.counted]
scoreboard players set #most weapons.calc -1
execute as @e[tag=weapons.counted] run scoreboard players operation #most weapons.calc > @s weapons.t.age
execute if score #count weapons.calc matches 2.. as @e[tag=weapons.counted] if score @s weapons.t.age = #most weapons.calc run tag @s add weapons.oldest
execute as @e[tag=weapons.oldest, limit=1] at @s run function weapons:node/telum/salvage/torn
execute as @e[tag=weapons.oldest, limit=1] run function weapons:ability/thing/remove
tag @e[tag=weapons.oldest] remove weapons.oldest
tag @e[tag=weapons.counted] remove weapons.counted
scoreboard players set #t.kind weapons.calc 48
scoreboard players set #t.life weapons.calc 300
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/48
playsound minecraft:block.wood.place player @a ~ ~ ~ 1 0.8
playsound minecraft:item.crossbow.loading_end player @a ~ ~ ~ 1 0.7
