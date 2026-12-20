scoreboard players set @s weapons.m.flag 0
scoreboard players set #p.event weapons.calc 14
execute anchored eyes positioned ^-0.35 ^-0.15 ^0.9 anchored feet unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/353
playsound minecraft:entity.wolf.growl player @a ~ ~ ~ 0.5 1.5
