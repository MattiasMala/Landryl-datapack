scoreboard players add #eater.ate weapons.calc 1
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/116
playsound minecraft:block.amethyst_block.break player @a ~ ~ ~ 0.6 0.6
kill @s
