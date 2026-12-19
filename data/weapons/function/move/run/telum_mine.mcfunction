execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.631f, -0.271f, 0.834f], left_rotation: [-0.1736f, 0.0f, 0.0f, 0.9848f], scale: [0.668f, 0.668f, 0.668f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.631f, -0.271f, 0.784f], left_rotation: [-0.1736f, 0.0f, 0.0f, 0.9848f], scale: [0.668f, 0.668f, 0.668f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 2, start_interpolation: 0}
execute if score @s weapons.move_t matches 0 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -35.0f}
execute if score @s weapons.move_t matches 1 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -30.0f}
execute if score @s weapons.move_t matches 2 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -25.0f}
execute if score @s weapons.move_t matches 3 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -20.0f}
execute if score @s weapons.move_t matches 4 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -14.0f}
execute if score @s weapons.move_t matches 5 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -8.0f}
execute if score @s weapons.move_t matches 0 run item modify entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] contents weapons:move/stage_0
execute if score @s weapons.move_t matches 3 run item modify entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] contents weapons:move/stage_1
execute if score @s weapons.move_t matches 5 run item modify entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] contents weapons:move/stage_2
execute if score @s weapons.move_t matches 6 run item modify entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] contents weapons:move/stage_3
execute if score @s weapons.move_t matches 0 run function weapons:ability/telum/blast_mine/throw
execute if score @s weapons.move_t matches 6.. run function weapons:move/finish
