scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.guard] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
execute if score @s weapons.guard matches 1.. run function weapons:move/gladius/guard_show/nested_execute_0
execute if score @s weapons.guard matches 2.. run function weapons:move/gladius/guard_show/nested_execute_1
execute if score @s weapons.guard matches 3.. run function weapons:move/gladius/guard_show/nested_execute_2
