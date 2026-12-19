execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.22f, -0.16f, 0.72f], left_rotation: [0.5393f, 0.3142f, 0.0758f, 0.7776f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.2f, -0.24f, 0.74f], left_rotation: [0.6365f, 0.287f, 0.0895f, 0.7103f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
execute if score @s weapons.move_t matches 6 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.6f, -0.5f, 0.8f], left_rotation: [0.3208f, 0.4795f, 0.0688f, 0.8139f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 2, start_interpolation: 0}
execute if score @s weapons.move_t matches 0 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -72.0f}
execute if score @s weapons.move_t matches 1 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -51.0f}
execute if score @s weapons.move_t matches 2 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -30.0f}
execute if score @s weapons.move_t matches 3 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: -9.0f}
execute if score @s weapons.move_t matches 4..6 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: 12.0f}
execute if score @s weapons.move_t matches 7 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: 6.0f}
execute if score @s weapons.move_t matches 4 run function weapons:ability/gladius/mortal_strike/hit
execute if score @s weapons.move_t matches 8.. run function weapons:move/finish
