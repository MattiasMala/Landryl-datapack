scoreboard players operation @s weapons.a.gathered = @s weapons.channel_t
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.ire] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
function weapons:move/defaults
scoreboard players set #cool weapons.calc 0
function weapons:move/start/focus_ire
