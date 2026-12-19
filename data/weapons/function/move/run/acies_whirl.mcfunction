execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.1f, -0.46f, 0.7f], left_rotation: [0.2759f, 0.519f, 0.3798f, 0.7143f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.1f, -0.46f, 0.7f], left_rotation: [0.4059f, 0.6755f, 0.3171f, 0.5277f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 2, start_interpolation: 0}
execute if score @s weapons.move_t matches 3 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.1f, -0.46f, 0.7f], left_rotation: [0.2759f, 0.519f, 0.3798f, 0.7143f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
execute if score @s weapons.move_t matches 6 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.55f, -0.56f, 0.75f], left_rotation: [0.3473f, 0.4865f, 0.0513f, 0.8001f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 2, start_interpolation: 0}
execute if score @s weapons.move_t matches 0 run data modify storage weapons:tmp lead merge value {yaw: 55.0f, pitch: -4.0f}
execute if score @s weapons.move_t matches 1 run data modify storage weapons:tmp lead merge value {yaw: 18.3f, pitch: -0.7f}
execute if score @s weapons.move_t matches 2 run data modify storage weapons:tmp lead merge value {yaw: -18.3f, pitch: 2.7f}
execute if score @s weapons.move_t matches 3 run data modify storage weapons:tmp lead merge value {yaw: -55.0f, pitch: 6.0f}
execute if score @s weapons.move_t matches 4 run data modify storage weapons:tmp lead merge value {yaw: -18.3f, pitch: 2.7f}
execute if score @s weapons.move_t matches 5 run data modify storage weapons:tmp lead merge value {yaw: 18.3f, pitch: -0.7f}
execute if score @s weapons.move_t matches 6 run data modify storage weapons:tmp lead merge value {yaw: 55.0f, pitch: -4.0f}
execute if score @s weapons.move_t matches 7 run data modify storage weapons:tmp lead merge value {yaw: 27.5f, pitch: -2.0f}
execute if score @s weapons.move_t matches 0 run function weapons:ability/acies/whirling_blades/go
function weapons:ability/acies/whirling_blades/cut
execute if score @s weapons.move_t matches 7 run function weapons:ability/acies/whirling_blades/done
execute if score @s weapons.move_t matches 8.. run function weapons:move/finish
