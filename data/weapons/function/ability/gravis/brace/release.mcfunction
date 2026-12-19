scoreboard players set @s weapons.a.bracing 0
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.brace] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
function weapons:move/defaults
scoreboard players set #cool weapons.calc 0
function weapons:move/start/gravis_release
