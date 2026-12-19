scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.soul] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
execute if score @s weapons.a.souls matches 1.. run function weapons:ability/hasta/reap/souls/nested_execute_0
execute if score @s weapons.a.souls matches 2.. run function weapons:ability/hasta/reap/souls/nested_execute_1
execute if score @s weapons.a.souls matches 3.. run function weapons:ability/hasta/reap/souls/nested_execute_2
execute if score @s weapons.a.souls matches 4.. run function weapons:ability/hasta/reap/souls/nested_execute_3
execute if score @s weapons.a.souls matches 5.. run function weapons:ability/hasta/reap/souls/nested_execute_4
