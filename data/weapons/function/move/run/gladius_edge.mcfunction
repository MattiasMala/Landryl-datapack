execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.08f, -0.42f, 0.7f], left_rotation: [0.3954f, 0.5862f, 0.3954f, 0.5862f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 6 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.6f, -0.5f, 0.8f], left_rotation: [0.3208f, 0.4795f, 0.0688f, 0.8139f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 2, start_interpolation: 0}
execute if score @s weapons.move_t matches 0 run data modify storage weapons:tmp lead merge value {yaw: 120.0f, pitch: 6.0f}
execute if score @s weapons.move_t matches 1 run data modify storage weapons:tmp lead merge value {yaw: 60.0f, pitch: 5.7f}
execute if score @s weapons.move_t matches 2 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: 5.3f}
execute if score @s weapons.move_t matches 3 run data modify storage weapons:tmp lead merge value {yaw: -60.0f, pitch: 5.0f}
execute if score @s weapons.move_t matches 4 run data modify storage weapons:tmp lead merge value {yaw: -120.0f, pitch: 4.7f}
execute if score @s weapons.move_t matches 5 run data modify storage weapons:tmp lead merge value {yaw: -180.0f, pitch: 4.3f}
execute if score @s weapons.move_t matches 6 run data modify storage weapons:tmp lead merge value {yaw: -240.0f, pitch: 4.0f}
execute if score @s weapons.move_t matches 7 run data modify storage weapons:tmp lead merge value {yaw: -300.0f, pitch: 2.0f}
execute if score @s weapons.move_t matches 4 run function weapons:ability/gladius/sweeping_edge/hit
execute if score @s weapons.move_t matches 8.. run function weapons:move/finish
