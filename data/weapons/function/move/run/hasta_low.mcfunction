execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.05f, -0.5f, 0.5f], left_rotation: [0.329f, 0.4698f, 0.4698f, 0.671f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.05f, -0.5f, 0.5f], left_rotation: [0.4581f, 0.6542f, 0.3452f, 0.493f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
execute if score @s weapons.move_t matches 4 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.55f, -0.52f, 0.6f], left_rotation: [0.4312f, 0.4423f, 0.1208f, 0.7771f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
execute if score @s weapons.move_t matches 0 run data modify storage weapons:tmp lead merge value {yaw: 65.0f, pitch: 26.0f}
execute if score @s weapons.move_t matches 1 run data modify storage weapons:tmp lead merge value {yaw: 32.5f, pitch: 26.0f}
execute if score @s weapons.move_t matches 2 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: 26.0f}
execute if score @s weapons.move_t matches 3 run data modify storage weapons:tmp lead merge value {yaw: -32.5f, pitch: 26.0f}
execute if score @s weapons.move_t matches 4 run data modify storage weapons:tmp lead merge value {yaw: -65.0f, pitch: 26.0f}
execute if score @s weapons.move_t matches 5 run data modify storage weapons:tmp lead merge value {yaw: -43.3f, pitch: 17.3f}
execute if score @s weapons.move_t matches 6 run data modify storage weapons:tmp lead merge value {yaw: -21.7f, pitch: 8.7f}
execute if score @s weapons.move_t matches 3 run function weapons:move/hasta/low
execute if score @s weapons.move_t matches 7.. run function weapons:move/finish
