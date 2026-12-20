scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.wolf] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.counted
execute store result score #count weapons.calc if entity @e[tag=weapons.counted]
scoreboard players set #most weapons.calc -1
execute as @e[tag=weapons.counted] run scoreboard players operation #most weapons.calc > @s weapons.t.age
execute if score #count weapons.calc matches 1.. as @e[tag=weapons.counted] if score @s weapons.t.age = #most weapons.calc run tag @s add weapons.oldest
execute as @e[tag=weapons.oldest, limit=1] run function weapons:ability/thing/remove
tag @e[tag=weapons.oldest] remove weapons.oldest
tag @e[tag=weapons.counted] remove weapons.counted
execute if score @s weapons.node.telum.pack_leader matches 1.. run function weapons:node/telum/pack_leader/second
scoreboard players set #t.kind weapons.calc 45
scoreboard players set #t.life weapons.calc 600
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:wolf run function weapons:ability/thing/make/45
execute positioned ~ ~0.6 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/305
playsound minecraft:entity.wolf.howl player @a ~ ~ ~ 0.8 1.2
function weapons:impact/hit/75
