execute on origin if entity @s[type=player] run return 0
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/163
playsound minecraft:entity.item.break player @a ~ ~ ~ 0.5 1.4
kill @s
