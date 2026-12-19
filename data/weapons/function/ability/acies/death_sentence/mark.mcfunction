scoreboard players set #look weapons.calc 40
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
execute unless entity @e[tag=weapons.aim] run return run function weapons:ability/acies/death_sentence/none
scoreboard players set @e[tag=weapons.aim] weapons.a.sentenced 160
scoreboard players operation @e[tag=weapons.aim] weapons.a.sentenced.by = @s weapons.pid
tag @e[tag=weapons.aim] add weapons.marked
scoreboard players set @e[tag=weapons.aim] weapons.a.sentence_sum 0
execute as @e[tag=weapons.aim, limit=1] at @s run function weapons:ability/acies/death_sentence/mark/nested_execute_0
execute at @e[tag=weapons.aim, limit=1] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/22
execute at @e[tag=weapons.aim, limit=1] run function weapons:impact/hit/6
playsound minecraft:entity.wither.ambient player @a ~ ~ ~ 0.6 1.6
function weapons:ability/look/done
