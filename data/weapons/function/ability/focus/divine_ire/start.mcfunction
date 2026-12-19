scoreboard players set @s weapons.a.gathered 0
scoreboard players set @s weapons.channel 4
scoreboard players set @s weapons.channel_t 0
scoreboard players operation @s weapons.channel_key = #cast.key weapons.calc
scoreboard players set @s weapons.channel_gap 0
scoreboard players set @s weapons.channel_tap 0
scoreboard players set @s weapons.channel_held 0
function weapons:move/defaults
scoreboard players set #cool weapons.calc 0
function weapons:move/start/focus_gather
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.ire] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/89
playsound minecraft:block.beacon.ambient player @a ~ ~ ~ 1 1.8
