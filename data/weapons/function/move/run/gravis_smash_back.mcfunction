execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.18f, -0.12f, 0.76f], left_rotation: [0.4938f, 0.3104f, 0.0782f, 0.8085f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.16f, -0.26f, 0.95f], left_rotation: [0.6609f, 0.2663f, 0.1047f, 0.6938f], scale: [1.1f, 1.1f, 1.1f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
execute if score @s weapons.move_t matches 5 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.05f, -0.4f, 0.78f], left_rotation: [0.3455f, -0.4755f, -0.4755f, 0.6545f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 2, start_interpolation: 0}
execute if score @s weapons.move_t matches 7 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.05f, -0.4f, 0.78f], left_rotation: [-0.4815f, 0.6627f, 0.3371f, -0.464f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 4, start_interpolation: 0}
execute if score @s weapons.move_t matches 11 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.55f, -0.55f, 0.78f], left_rotation: [0.2903f, 0.5128f, 0.0468f, 0.8066f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 4, start_interpolation: 0}
execute if score @s weapons.move_t matches 0..1 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -82.0f}
execute if score @s weapons.move_t matches 2 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -50.0f}
execute if score @s weapons.move_t matches 3 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -18.0f}
execute if score @s weapons.move_t matches 4..5 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: 14.0f}
execute if score @s weapons.move_t matches 6 run data modify storage weapons:tmp lead merge value {yaw: -25.0f, pitch: 14.0f}
execute if score @s weapons.move_t matches 7 run data modify storage weapons:tmp lead merge value {yaw: -50.0f, pitch: 14.0f}
execute if score @s weapons.move_t matches 8 run data modify storage weapons:tmp lead merge value {yaw: -24.5f, pitch: 9.0f}
execute if score @s weapons.move_t matches 9 run data modify storage weapons:tmp lead merge value {yaw: 1.0f, pitch: 4.0f}
execute if score @s weapons.move_t matches 10 run data modify storage weapons:tmp lead merge value {yaw: 26.5f, pitch: -1.0f}
execute if score @s weapons.move_t matches 11 run data modify storage weapons:tmp lead merge value {yaw: 52.0f, pitch: -6.0f}
execute if score @s weapons.move_t matches 12 run data modify storage weapons:tmp lead merge value {yaw: 39.0f, pitch: -4.5f}
execute if score @s weapons.move_t matches 13 run data modify storage weapons:tmp lead merge value {yaw: 26.0f, pitch: -3.0f}
execute if score @s weapons.move_t matches 14 run data modify storage weapons:tmp lead merge value {yaw: 13.0f, pitch: -1.5f}
execute if score @s weapons.move_t matches 4 run function weapons:move/gravis/smash
execute if score @s weapons.move_t matches 10 run function weapons:move/gravis/backhand
execute if score @s weapons.move_t matches 15.. run function weapons:move/finish
