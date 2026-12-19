scoreboard players set @s weapons.a.umbral 120
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.umbral] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/19
playsound minecraft:item.trident.riptide_1 player @a ~ ~ ~ 0.5 1.7
function weapons:impact/hit/7
