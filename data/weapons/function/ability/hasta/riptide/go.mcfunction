scoreboard players set #launch weapons.calc 145
execute if predicate weapons:wet run scoreboard players set #launch weapons.calc 146
function weapons:ability/launch
scoreboard players operation #me weapons.calc = @s weapons.pid
execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.a.tide_cut = #me weapons.calc run scoreboard players set @s weapons.a.tide_cut 0
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/262
playsound minecraft:item.trident.riptide_3 player @a ~ ~ ~ 0.9 1
function weapons:impact/hit/38
