scoreboard players set @s weapons.channel 6
scoreboard players set @s weapons.channel_t 0
scoreboard players operation @s weapons.channel_key = #cast.key weapons.calc
scoreboard players set @s weapons.channel_gap 0
scoreboard players set @s weapons.channel_tap 0
scoreboard players set @s weapons.channel_held 0
function weapons:move/defaults
scoreboard players set #cool weapons.calc 0
function weapons:move/start/gladius_storm_spin
playsound minecraft:item.trident.riptide_3 player @a ~ ~ ~ 0.7 1.4
function weapons:impact/hit/39
