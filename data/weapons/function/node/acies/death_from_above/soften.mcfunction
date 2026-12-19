execute unless score @s weapons.hit.fall matches 1 run return 0
scoreboard players set #damage weapons.calc 0
scoreboard players set @s weapons.a.death_from_above_safe 0
execute positioned ~ ~0.2 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/53
playsound minecraft:block.cloth.fall player @a ~ ~ ~ 0.6 0.8
