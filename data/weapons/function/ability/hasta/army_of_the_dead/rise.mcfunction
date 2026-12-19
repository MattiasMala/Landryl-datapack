scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.shade] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.counted
execute store result score #count weapons.calc if entity @e[tag=weapons.counted]
scoreboard players set #most weapons.calc -1
execute as @e[tag=weapons.counted] run scoreboard players operation #most weapons.calc > @s weapons.t.age
execute if score #count weapons.calc matches 6.. as @e[tag=weapons.counted] if score @s weapons.t.age = #most weapons.calc run tag @s add weapons.oldest
execute as @e[tag=weapons.oldest, limit=1] run function weapons:ability/thing/remove
tag @e[tag=weapons.oldest] remove weapons.oldest
tag @e[tag=weapons.counted] remove weapons.counted
scoreboard players add #shade_slot weapons.calc 1
execute positioned ~ ~0.3 ~ run function weapons:ability/hasta/army_of_the_dead/rise/nested_execute_0
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/48
particle minecraft:soul ~ ~0.5 ~ 0.3 0.4 0.3 0.04 8
