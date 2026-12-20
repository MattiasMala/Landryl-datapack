scoreboard players set #launch weapons.calc 15
function weapons:ability/launch/band
function weapons:ability/launch
scoreboard players operation #again weapons.calc = @s weapons.a.redash
scoreboard players set @s weapons.a.redash 0
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.redash] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
execute unless score #again weapons.calc matches 1.. run function weapons:ability/gladius/dash_strike/first
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/140
playsound minecraft:item.trident.riptide_1 player @a ~ ~ ~ 0.6 1.6
execute if score @s weapons.node.gladius.slipstream matches 1.. run function weapons:node/gladius/slipstream/drag
execute if score @s weapons.node.gladius.momentum matches 1.. run scoreboard players set @s weapons.a.momentum 60
