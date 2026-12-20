function weapons:move/defaults
scoreboard players set #cool weapons.calc 0
function weapons:move/start/gladius_cuts
scoreboard players set @s weapons.a.cuts 40
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/149
playsound minecraft:item.trident.riptide_2 player @a ~ ~ ~ 0.8 1.8
function weapons:impact/hit/39
