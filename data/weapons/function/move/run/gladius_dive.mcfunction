scoreboard players set @s weapons.busy 2
execute if score @s weapons.move_t matches 3.. run scoreboard players set @s weapons.move_t 2
execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.18f, 0.02f, 0.6f], left_rotation: [0.7988f, -0.0324f, -0.5857f, 0.1336f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.18f, -0.02f, 0.62f], left_rotation: [0.7997f, -0.0052f, -0.5906f, 0.1079f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: 5.0f}
execute if score @s weapons.move_t matches 2 run data modify storage weapons:tmp lead merge value {yaw: 0.0f, pitch: 10.0f}
function weapons:move/gladius/diving
