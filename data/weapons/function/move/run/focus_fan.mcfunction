execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.38f, -0.36f, 0.85f], left_rotation: [0.5353f, 0.4608f, 0.0365f, 0.7069f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 3 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.6f, -0.46f, 0.8f], left_rotation: [0.1054f, 0.4791f, -0.0006f, 0.8714f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
execute if score @s weapons.move_t matches 0 run data modify storage weapons:tmp lead merge value {yaw: 30.0f, pitch: 0.0f}
execute if score @s weapons.move_t matches 1 run data modify storage weapons:tmp lead merge value {yaw: 10.0f, pitch: 0.0f}
execute if score @s weapons.move_t matches 2 run data modify storage weapons:tmp lead merge value {yaw: -10.0f, pitch: 0.0f}
execute if score @s weapons.move_t matches 3 run data modify storage weapons:tmp lead merge value {yaw: -30.0f, pitch: 0.0f}
execute if score @s weapons.move_t matches 4 run data modify storage weapons:tmp lead merge value {yaw: -20.0f, pitch: 0.0f}
execute if score @s weapons.move_t matches 5 run data modify storage weapons:tmp lead merge value {yaw: -10.0f, pitch: 0.0f}
execute if score @s weapons.move_t matches 0 run function weapons:move/focus/fan
execute if score @s weapons.move_t matches 6.. run function weapons:move/finish
