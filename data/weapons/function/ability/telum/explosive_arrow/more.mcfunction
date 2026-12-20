scoreboard players add @e[tag=weapons.same, limit=1] weapons.t.a 1
execute at @e[tag=weapons.same, limit=1] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/313
tag @e[tag=weapons.same] remove weapons.same
playsound minecraft:block.note_block.hat player @a ~ ~ ~ 1 1.4
