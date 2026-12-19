execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.05f, -0.4f, 0.78f], left_rotation: [0.3851f, 0.593f, 0.3851f, 0.593f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 9 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.55f, -0.55f, 0.78f], left_rotation: [0.2903f, 0.5128f, 0.0468f, 0.8066f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
execute if score @s weapons.move_t matches 0..1 run data modify storage weapons:tmp lead merge value {yaw: 120.0f, pitch: 8.0f}
execute if score @s weapons.move_t matches 2 run data modify storage weapons:tmp lead merge value {yaw: 75.0f, pitch: 7.8f}
execute if score @s weapons.move_t matches 3 run data modify storage weapons:tmp lead merge value {yaw: 30.0f, pitch: 7.5f}
execute if score @s weapons.move_t matches 4 run data modify storage weapons:tmp lead merge value {yaw: -15.0f, pitch: 7.2f}
execute if score @s weapons.move_t matches 5 run data modify storage weapons:tmp lead merge value {yaw: -60.0f, pitch: 7.0f}
execute if score @s weapons.move_t matches 6 run data modify storage weapons:tmp lead merge value {yaw: -105.0f, pitch: 6.8f}
execute if score @s weapons.move_t matches 7 run data modify storage weapons:tmp lead merge value {yaw: -150.0f, pitch: 6.5f}
execute if score @s weapons.move_t matches 8 run data modify storage weapons:tmp lead merge value {yaw: -195.0f, pitch: 6.2f}
execute if score @s weapons.move_t matches 9 run data modify storage weapons:tmp lead merge value {yaw: -240.0f, pitch: 6.0f}
execute if score @s weapons.move_t matches 10 run data modify storage weapons:tmp lead merge value {yaw: -280.0f, pitch: 4.0f}
execute if score @s weapons.move_t matches 11 run data modify storage weapons:tmp lead merge value {yaw: -320.0f, pitch: 2.0f}
execute if score @s weapons.move_t matches 5 run function weapons:move/gravis/spin
execute if score @s weapons.move_t matches 12.. run function weapons:move/finish
