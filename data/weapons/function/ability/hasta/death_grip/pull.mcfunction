scoreboard players set #look weapons.calc 30
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
execute unless entity @e[tag=weapons.aim] run return run function weapons:ability/hasta/death_grip/none
tag @e[tag=weapons.aim] add weapons.target
scoreboard players set #s.factor weapons.calc 1000
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
scoreboard players set @e[tag=weapons.aim] weapons.a.gripped 200
scoreboard players operation @e[tag=weapons.aim] weapons.a.gripped.by = @s weapons.pid
tag @e[tag=weapons.aim] add weapons.marked
execute as @e[tag=weapons.aim, limit=1] run function weapons:ability/hasta/death_grip/pull/nested_execute_0
execute as @e[tag=weapons.aim, limit=1] at @s run function weapons:ability/hasta/death_grip/pull/nested_execute_1
execute as @e[tag=weapons.aim, limit=1] unless score @s weapons.eid matches 1.. run function weapons:move/new_eid
scoreboard players operation #chained weapons.calc = @e[tag=weapons.aim, limit=1] weapons.eid
scoreboard players set #link weapons.calc 1
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
scoreboard players set #link weapons.calc 2
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
scoreboard players set #link weapons.calc 3
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
scoreboard players set #link weapons.calc 4
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
scoreboard players set #link weapons.calc 5
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
scoreboard players set #link weapons.calc 6
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
scoreboard players set #link weapons.calc 7
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
scoreboard players set #link weapons.calc 8
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
scoreboard players set #link weapons.calc 9
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
scoreboard players set #link weapons.calc 10
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
scoreboard players set #link weapons.calc 11
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
scoreboard players set #link weapons.calc 12
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
scoreboard players set #link weapons.calc 13
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
scoreboard players set #link weapons.calc 14
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
scoreboard players set #link weapons.calc 15
scoreboard players set #t.kind weapons.calc 34
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/34
execute at @e[tag=weapons.aim] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/251
execute at @e[tag=weapons.aim, limit=1] run function weapons:impact/hit/7
function weapons:ability/look/done
playsound minecraft:entity.evoker.prepare_summon player @a ~ ~ ~ 0.6 1.7
