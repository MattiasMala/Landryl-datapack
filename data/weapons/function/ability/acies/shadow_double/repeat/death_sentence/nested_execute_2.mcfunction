execute as @e[tag=weapons.mirror, limit=1] at @s run function weapons:ability/acies/shadow_double/repeat/death_sentence/nested_execute_1
execute at @e[tag=weapons.mirror, limit=1] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/45
execute at @e[tag=weapons.mirror, limit=1] run function weapons:impact/hit/6
playsound minecraft:entity.wither.ambient player @a ~ ~ ~ 0.6 1.6
