scoreboard players set @s weapons.channel 2
scoreboard players set @s weapons.channel_t 0
scoreboard players operation @s weapons.channel_key = #cast.key weapons.calc
scoreboard players set @s weapons.channel_gap 0
scoreboard players set @s weapons.channel_tap 0
scoreboard players set @s weapons.channel_held 0
function weapons:move/defaults
scoreboard players set #cool weapons.calc 0
function weapons:move/start/focus_pour
playsound minecraft:item.firecharge.use player @a ~ ~ ~ 0.8 1.2
function weapons:impact/hit/15
