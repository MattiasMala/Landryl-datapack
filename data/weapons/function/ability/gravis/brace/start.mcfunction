scoreboard players set @s weapons.a.bracing 1
scoreboard players set @s weapons.a.blocked 0
scoreboard players set @s weapons.channel 7
scoreboard players set @s weapons.channel_t 0
scoreboard players operation @s weapons.channel_key = #cast.key weapons.calc
scoreboard players set @s weapons.channel_gap 0
scoreboard players set @s weapons.channel_tap 0
scoreboard players set @s weapons.channel_held 0
function weapons:move/defaults
scoreboard players set #cool weapons.calc 0
function weapons:move/start/gravis_brace
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.brace] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/185
playsound minecraft:item.armor.equip_netherite player @a ~ ~ ~ 0.9 0.8
