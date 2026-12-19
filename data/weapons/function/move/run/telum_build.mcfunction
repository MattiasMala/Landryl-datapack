execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.631f, -0.271f, 0.834f], left_rotation: [-0.1736f, 0.0f, 0.0f, 0.9848f], scale: [0.668f, 0.668f, 0.668f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.3f, -0.52f, 0.9f], left_rotation: [0.0872f, 0.0f, 0.0f, 0.9962f], scale: [0.668f, 0.668f, 0.668f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 2, start_interpolation: 0}
execute if score @s weapons.move_t matches 5 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.631f, -0.271f, 0.834f], left_rotation: [-0.1736f, 0.0f, 0.0f, 0.9848f], scale: [0.668f, 0.668f, 0.668f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 2, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: 5.3f}
execute if score @s weapons.move_t matches 2 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: 10.7f}
execute if score @s weapons.move_t matches 3..5 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: 16.0f}
execute if score @s weapons.move_t matches 6 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: 8.0f}
execute if score @s weapons.move_t matches 0 run function weapons:ability/telum/ballista/build
execute if score @s weapons.move_t matches 7.. run function weapons:move/finish
