execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.05f, -0.42f, 0.55f], left_rotation: [0.288f, 0.4793f, 0.427f, 0.7106f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.05f, -0.42f, 0.55f], left_rotation: [0.4406f, 0.6785f, 0.3201f, 0.493f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
execute if score @s weapons.move_t matches 4 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.55f, -0.52f, 0.6f], left_rotation: [0.4312f, 0.4423f, 0.1208f, 0.7771f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
execute if score @s weapons.move_t matches 0 run data modify storage weapons:tmp lead merge value {yaw: 85.0f, pitch: 0.0f}
execute if score @s weapons.move_t matches 1 run data modify storage weapons:tmp lead merge value {yaw: 42.5f, pitch: 3.0f}
execute if score @s weapons.move_t matches 2 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: 6.0f}
execute if score @s weapons.move_t matches 3 run data modify storage weapons:tmp lead merge value {yaw: -42.5f, pitch: 9.0f}
execute if score @s weapons.move_t matches 4 run data modify storage weapons:tmp lead merge value {yaw: -85.0f, pitch: 12.0f}
execute if score @s weapons.move_t matches 5 run data modify storage weapons:tmp lead merge value {yaw: -56.7f, pitch: 8.0f}
execute if score @s weapons.move_t matches 6 run data modify storage weapons:tmp lead merge value {yaw: -28.3f, pitch: 4.0f}
execute if score @s weapons.move_t matches 3 run function weapons:ability/hasta/reap/sweep
execute if score @s weapons.move_t matches 7.. run function weapons:move/finish
