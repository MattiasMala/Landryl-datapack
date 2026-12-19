scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.barrage] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
execute if score @s weapons.barrage matches 1.. run function weapons:move/focus/charges/nested_execute_0
execute if score @s weapons.barrage matches 2.. run function weapons:move/focus/charges/nested_execute_1
execute if score @s weapons.barrage matches 3.. run function weapons:move/focus/charges/nested_execute_2
execute if score @s weapons.barrage matches 4.. run function weapons:move/focus/charges/nested_execute_3
