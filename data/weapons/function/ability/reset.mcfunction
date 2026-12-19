scoreboard players set @s weapons.charging 0
execute if score @s weapons.sneak_t matches 1.. run scoreboard players set @s weapons.sneak_t 0
scoreboard players set @s weapons.cast 0
scoreboard players set @s weapons.channel 0
scoreboard players set @s weapons.impulse 0
scoreboard players set @s weapons.launch 0
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing] if score @s weapons.t.owner = #owner weapons.calc run function weapons:ability/thing/remove
execute as @e[type=minecraft:item_display, tag=weapons.vfx] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
