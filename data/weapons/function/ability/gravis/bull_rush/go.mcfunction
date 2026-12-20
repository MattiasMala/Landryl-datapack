scoreboard players set #launch weapons.calc 28
function weapons:ability/launch/band
function weapons:ability/launch
scoreboard players set @s weapons.a.rushing 1
function weapons:node/gravis/battering_ram/ready
scoreboard players operation #me weapons.calc = @s weapons.pid
execute as @e[distance=..32, type=!#weapons:not_target, type=!player] if score @s weapons.a.rushed = #me weapons.calc run scoreboard players set @s weapons.a.rushed 0
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/183
playsound minecraft:entity.ravager.step player @a ~ ~ ~ 1 0.7
function weapons:impact/hit/26
