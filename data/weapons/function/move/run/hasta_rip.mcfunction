execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.3f, -0.36f, 1.0f], left_rotation: [0.6029f, 0.4064f, 0.1101f, 0.6776f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 8 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.55f, -0.52f, 0.6f], left_rotation: [0.4312f, 0.4423f, 0.1208f, 0.7771f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
execute if score @s weapons.move_t matches 0 run function weapons:ability/hasta/riptide/go
function weapons:ability/hasta/riptide/cut
execute if score @s weapons.move_t matches 10 run function weapons:ability/hasta/riptide/done
execute if score @s weapons.move_t matches 11.. run function weapons:move/finish
