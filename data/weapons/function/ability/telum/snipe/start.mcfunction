scoreboard players set @s weapons.channel 8
scoreboard players set @s weapons.channel_t 0
scoreboard players operation @s weapons.channel_key = #cast.key weapons.calc
scoreboard players set @s weapons.channel_gap 0
scoreboard players set @s weapons.channel_tap 0
scoreboard players set @s weapons.channel_held 0
function weapons:move/defaults
scoreboard players set #cool weapons.calc 0
function weapons:move/start/telum_aim
playsound minecraft:item.crossbow.loading_start player @a ~ ~ ~ 1 0.6
