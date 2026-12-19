execute unless score @s weapons.hit.fall matches 1 run return 0
execute unless score @s weapons.attack matches 4 run return 0
scoreboard players set #damage weapons.calc 0
execute positioned ~ ~0.2 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/165
playsound minecraft:block.cloth.fall player @a ~ ~ ~ 0.6 1.0
