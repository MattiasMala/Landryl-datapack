scoreboard players set @s weapons.charging 0
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.charging] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
