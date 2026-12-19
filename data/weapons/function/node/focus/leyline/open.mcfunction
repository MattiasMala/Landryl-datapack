scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.node.leyline] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.counted
execute store result score #count weapons.calc if entity @e[tag=weapons.counted]
scoreboard players set #most weapons.calc -1
execute as @e[tag=weapons.counted] run scoreboard players operation #most weapons.calc > @s weapons.t.age
execute if score #count weapons.calc matches 1.. as @e[tag=weapons.counted] if score @s weapons.t.age = #most weapons.calc run tag @s add weapons.oldest
execute as @e[tag=weapons.oldest, limit=1] run function weapons:ability/thing/remove
tag @e[tag=weapons.oldest] remove weapons.oldest
tag @e[tag=weapons.counted] remove weapons.counted
scoreboard players set #t.kind weapons.calc 19
scoreboard players set #t.life weapons.calc 100
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/19
playsound minecraft:block.amethyst_block.resonate player @a ~ ~ ~ 0.8 1.2
