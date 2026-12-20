scoreboard players operation #mark.by weapons.calc = #wf.by weapons.calc
scoreboard players set @s weapons.a.burning 60
scoreboard players operation @s weapons.a.burning.by = #mark.by weapons.calc
tag @s add weapons.marked
execute on passengers run kill @s[tag=weapons.icon.burning]
tag @s add weapons.vfx_mount
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/71
tag @s remove weapons.vfx_mount
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/79
playsound minecraft:item.firecharge.use player @a ~ ~ ~ 0.4 1.4
