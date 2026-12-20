scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.umbral] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
