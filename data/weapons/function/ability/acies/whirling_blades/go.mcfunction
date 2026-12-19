scoreboard players set #launch weapons.calc 2
function weapons:ability/launch/band
function weapons:ability/launch
scoreboard players operation #me weapons.calc = @s weapons.pid
execute as @e[distance=..32, type=!#weapons:not_target, type=!player] if score @s weapons.a.whirl_cut = #me weapons.calc run scoreboard players set @s weapons.a.whirl_cut 0
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/3
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.8 1.4
