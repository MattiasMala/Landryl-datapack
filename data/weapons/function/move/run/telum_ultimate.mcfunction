execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.631f, -0.271f, 0.834f], left_rotation: [-0.1736f, 0.0f, 0.0f, 0.9848f], scale: [0.668f, 0.668f, 0.668f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.631f, -0.271f, 0.784f], left_rotation: [-0.1736f, 0.0f, 0.0f, 0.9848f], scale: [0.668f, 0.668f, 0.668f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 4, start_interpolation: 0}
execute if score @s weapons.move_t matches 15 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.631f, -0.271f, 0.744f], left_rotation: [-0.1736f, -0.003f, 0.0172f, 0.9847f], scale: [0.668f, 0.668f, 0.668f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 2, start_interpolation: 0}
execute if score @s weapons.move_t matches 17 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.631f, -0.271f, 0.744f], left_rotation: [-0.1736f, 0.003f, -0.0172f, 0.9847f], scale: [0.668f, 0.668f, 0.668f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 2, start_interpolation: 0}
execute if score @s weapons.move_t matches 19 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.631f, -0.271f, 0.744f], left_rotation: [-0.1736f, -0.0045f, 0.0258f, 0.9845f], scale: [0.668f, 0.668f, 0.668f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 2, start_interpolation: 0}
execute if score @s weapons.move_t matches 21 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.631f, -0.271f, 0.744f], left_rotation: [-0.1736f, 0.0045f, -0.0258f, 0.9845f], scale: [0.668f, 0.668f, 0.668f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 2, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -0.8f}
execute if score @s weapons.move_t matches 2 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -1.6f}
execute if score @s weapons.move_t matches 3 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -2.4f}
execute if score @s weapons.move_t matches 4 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -3.2f}
execute if score @s weapons.move_t matches 5 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -4.0f}
execute if score @s weapons.move_t matches 6 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -4.8f}
execute if score @s weapons.move_t matches 7 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -5.6f}
execute if score @s weapons.move_t matches 8 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -6.4f}
execute if score @s weapons.move_t matches 9 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -7.2f}
execute if score @s weapons.move_t matches 10 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -8.0f}
execute if score @s weapons.move_t matches 11 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -8.4f}
execute if score @s weapons.move_t matches 12 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -8.8f}
execute if score @s weapons.move_t matches 13 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -9.2f}
execute if score @s weapons.move_t matches 14 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -9.6f}
execute if score @s weapons.move_t matches 15..23 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -10.0f}
execute if score @s weapons.move_t matches 0 run item modify entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] contents weapons:move/stage_0
execute if score @s weapons.move_t matches 5 run item modify entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] contents weapons:move/stage_1
execute if score @s weapons.move_t matches 10 run item modify entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] contents weapons:move/stage_2
execute if score @s weapons.move_t matches 15 run item modify entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] contents weapons:move/stage_3
execute if score @s weapons.move_t matches 23.. run function weapons:move/finish
