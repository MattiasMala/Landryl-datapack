execute store result score #wild.left weapons.calc run data get entity @s Health 1000
execute unless score #wild.left weapons.calc matches 1.. run return 0
tag @s add weapons.wild_quarry
scoreboard players operation @s weapons.a.wild_quarry = #p.owner weapons.calc
execute on passengers run kill @s[tag=weapons.icon.wild]
tag @s add weapons.vfx_mount
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/336
tag @s remove weapons.vfx_mount
