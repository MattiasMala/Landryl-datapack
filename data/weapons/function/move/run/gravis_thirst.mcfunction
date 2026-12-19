execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.05f, -0.4f, 0.78f], left_rotation: [0.2886f, 0.4619f, 0.4444f, 0.7112f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.05f, -0.4f, 0.78f], left_rotation: [0.4755f, 0.6545f, 0.3455f, 0.4755f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 4, start_interpolation: 0}
execute if score @s weapons.move_t matches 7 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.55f, -0.55f, 0.78f], left_rotation: [0.2903f, 0.5128f, 0.0468f, 0.8066f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 4, start_interpolation: 0}
execute if score @s weapons.move_t matches 0..1 run data modify storage weapons:tmp lead merge value {yaw: 52.0f, pitch: -22.0f}
execute if score @s weapons.move_t matches 2 run data modify storage weapons:tmp lead merge value {yaw: 26.0f, pitch: -9.0f}
execute if score @s weapons.move_t matches 3 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: 4.0f}
execute if score @s weapons.move_t matches 4 run data modify storage weapons:tmp lead merge value {yaw: -26.0f, pitch: 17.0f}
execute if score @s weapons.move_t matches 5 run data modify storage weapons:tmp lead merge value {yaw: -52.0f, pitch: 30.0f}
execute if score @s weapons.move_t matches 6 run data modify storage weapons:tmp lead merge value {yaw: -56.0f, pitch: 32.0f}
execute if score @s weapons.move_t matches 7 run data modify storage weapons:tmp lead merge value {yaw: -60.0f, pitch: 34.0f}
execute if score @s weapons.move_t matches 8 run data modify storage weapons:tmp lead merge value {yaw: -45.0f, pitch: 25.5f}
execute if score @s weapons.move_t matches 9 run data modify storage weapons:tmp lead merge value {yaw: -30.0f, pitch: 17.0f}
execute if score @s weapons.move_t matches 10 run data modify storage weapons:tmp lead merge value {yaw: -15.0f, pitch: 8.5f}
execute if score @s weapons.move_t matches 4 run function weapons:ability/gravis/bloodthirst/hit
execute if score @s weapons.move_t matches 11.. run function weapons:move/finish
