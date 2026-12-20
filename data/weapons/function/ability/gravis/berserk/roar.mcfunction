scoreboard players set @s weapons.a.berserk 200
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.berserk] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/204
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/205
function weapons:impact/hit/23
