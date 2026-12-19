execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.08f, -0.42f, 0.7f], left_rotation: [0.3207f, 0.4755f, 0.4581f, 0.6791f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.08f, -0.42f, 0.7f], left_rotation: [0.4775f, 0.6336f, 0.3664f, 0.4862f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
execute if score @s weapons.move_t matches 4 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.6f, -0.5f, 0.8f], left_rotation: [0.3208f, 0.4795f, 0.0688f, 0.8139f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
execute if score @s weapons.move_t matches 0 run data modify storage weapons:tmp lead merge value {yaw: 58.0f, pitch: 0.0f}
execute if score @s weapons.move_t matches 1 run data modify storage weapons:tmp lead merge value {yaw: 29.0f, pitch: 3.5f}
execute if score @s weapons.move_t matches 2 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: 7.0f}
execute if score @s weapons.move_t matches 3 run data modify storage weapons:tmp lead merge value {yaw: -29.0f, pitch: 10.5f}
execute if score @s weapons.move_t matches 4 run data modify storage weapons:tmp lead merge value {yaw: -58.0f, pitch: 14.0f}
execute if score @s weapons.move_t matches 5 run data modify storage weapons:tmp lead merge value {yaw: -38.7f, pitch: 9.3f}
execute if score @s weapons.move_t matches 6 run data modify storage weapons:tmp lead merge value {yaw: -19.3f, pitch: 4.7f}
execute if score @s weapons.move_t matches 3 run function weapons:ability/gladius/wind_slash/cut
execute if score @s weapons.move_t matches 7.. run function weapons:move/finish
